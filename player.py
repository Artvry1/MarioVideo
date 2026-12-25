import cv2
import sys
import os
import traceback

def main():
    if getattr(sys, "frozen", False):
        base_path = sys._MEIPASS
    else:
        base_path = os.path.dirname(os.path.abspath(__file__))

    video_path = os.path.join(base_path, "video.mp4")

    video = cv2.VideoCapture(video_path)

    if not video.isOpened():
        raise RuntimeError("Не удалось открыть video.mp4")

    try:
        cv2.namedWindow("MarioVideo", cv2.WINDOW_NORMAL)
        cv2.setWindowProperty(
            "MarioVideo",
            cv2.WND_PROP_FULLSCREEN,
            cv2.WINDOW_FULLSCREEN
        )

        while True:
            success, frame = video.read()

            if not success:
                break

            cv2.imshow("MarioVideo", frame)

            if cv2.waitKey(1) & 0xFF == 27:
                break

    finally:
        video.release()
        cv2.destroyAllWindows()

if __name__ == "__main__":
    try:
        main()
    except Exception:
        error = traceback.format_exc()
        with open("MarioVideo_error.txt", "w", encoding="utf-8") as file:
            file.write(error)