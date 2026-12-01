from fastapi import APIRouter, HTTPException
from models.orders import NewOrder, Order

router = APIRouter(
    prefix="/api/orders",
    tags=["orders"],
    dependencies=[],
    responses={404: {"description": "Not found"}},
)

orders: list[Order] = []

last_order_id = 0


@router.get("/")
def read_items():
    return orders


@router.get("/{item_id}")
def read_item(item_id: int):
    if item_id < 0 or item_id >= len(orders):
        raise HTTPException(status_code=404, detail="Order not found")

    order = orders[item_id]
    return {"order": order}


@router.post("/")
def create_item(new_order: NewOrder):
    global last_order_id

    # Create the new order with auto-generated ID
    order: Order = Order(**new_order.dict())
    order.id = last_order_id
    last_order_id += 1
    orders.append(order)
    return {"id": order.id}
