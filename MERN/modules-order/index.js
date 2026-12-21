import order from "./data.js";
import { calculateOrderTotal } from "./utils.js";
import dayjs from "dayjs";

console.log(`Order ${order.id}`);
console.log(`Created: ${dayjs(order.createdAt).format("DD/MM/YYYY")}`);
console.log(`Total: $${calculateOrderTotal(order.items)}`);