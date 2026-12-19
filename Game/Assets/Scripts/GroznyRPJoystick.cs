using UnityEngine;
using UnityEngine.EventSystems;

namespace GroznyRP
{
    public class GroznyRPJoystick : MonoBehaviour,
        IPointerDownHandler,
        IPointerUpHandler,
        IDragHandler
    {
        public RectTransform background;
        public RectTransform handle;

        public Vector2 InputDirection { get; private set; }

        private float radius;

        private void Start()
        {
            if (background != null)
                radius = background.sizeDelta.x * 0.5f;
        }

        public void OnPointerDown(PointerEventData eventData)
        {
            OnDrag(eventData);
        }

        public void OnDrag(PointerEventData eventData)
        {
            if (background == null || handle == null ||
                radius <= 0f)
                return;

            RectTransformUtility.ScreenPointToLocalPointInRectangle(
                background,
                eventData.position,
                eventData.pressEventCamera,
                out Vector2 position
            );

            InputDirection =
                Vector2.ClampMagnitude(position / radius, 1f);

            handle.anchoredPosition = InputDirection * radius;
        }

        public void OnPointerUp(PointerEventData eventData)
        {
            InputDirection = Vector2.zero;

            if (handle != null)
                handle.anchoredPosition = Vector2.zero;
        }
    }
}
