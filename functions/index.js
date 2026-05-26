const { onCall, HttpsError } = require("firebase-functions/v2/https");
const { defineSecret } = require("firebase-functions/params");
const { setGlobalOptions } = require("firebase-functions/v2");
const logger = require("firebase-functions/logger");
const admin = require("firebase-admin");
const OpenAI = require("openai");

admin.initializeApp();
setGlobalOptions({ region: "us-central1", maxInstances: 10 });

const openAiApiKey = defineSecret("OPENAI_API_KEY");

exports.chatWithOpenAI = onCall(
  { secrets: [openAiApiKey] },
  async (request) => {
    const message = request.data?.message;

    if (typeof message !== "string" || message.trim().length === 0) {
      throw new HttpsError(
        "invalid-argument",
        'The function must be called with a non-empty "message" string.',
      );
    }

    const client = new OpenAI({
      apiKey: openAiApiKey.value(),
    });

    try {
      const response = await client.responses.create({
        model: "gpt-5",
        input: [
          {
            role: "system",
            content: [
              {
                type: "input_text",
                text:
                  "You are Eyad Shaheen AI, a helpful chatbot for Arabic and English users. Keep answers concise, clear, and friendly.",
              },
            ],
          },
          {
            role: "user",
            content: [
              {
                type: "input_text",
                text: message.trim(),
              },
            ],
          },
        ],
      });

      const reply = response.output_text?.trim();

      if (!reply) {
        throw new HttpsError("internal", "OpenAI returned an empty response.");
      }

      await admin.firestore().collection("ai_requests").add({
        message: message.trim(),
        reply,
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
      });

      return { reply };
    } catch (error) {
      logger.error("chatWithOpenAI failed", error);

      if (error instanceof HttpsError) {
        throw error;
      }

      throw new HttpsError(
        "internal",
        "Failed to generate a response from OpenAI.",
      );
    }
  },
);
