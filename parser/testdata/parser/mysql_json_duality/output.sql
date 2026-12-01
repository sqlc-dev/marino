CREATE JSON RELATIONAL DUALITY VIEW `customer_orders_dv` AS SELECT JSON_DUALITY_OBJECT('_id' : `customer_id`, 'customer_name' : `name`, 'orders' : (SELECT JSON_ARRAYAGG(JSON_DUALITY_OBJECT('order_id' : `order_id`, 'product' : `product`, 'amount' : `amount`)) FROM `orders` WHERE `orders`.`customer_id`=`customers`.`customer_id`)) FROM `customers`
-- case
CREATE JSON RELATIONAL DUALITY VIEW `order_dv` AS SELECT JSON_DUALITY_OBJECT(WITH (INSERT, UPDATE, DELETE) '_id' : `order_id`, 'product' : `product`, 'amount' : `amount`, 'customer' : (SELECT JSON_DUALITY_OBJECT(WITH (INSERT, UPDATE) 'customer_id' : `customer_id`, 'customer_name' : `name`) FROM `customers` WHERE `customers`.`customer_id`=`orders`.`customer_id`)) FROM `orders`
-- case
CREATE JSON DUALITY VIEW `v` AS SELECT JSON_DUALITY_OBJECT(WITH (UPDATE, CHECK) '_id' : `id`, 'status' : `status` WITH (NO UPDATE, NO CHECK)) FROM `t`
-- case
CREATE JSON DUALITY VIEW `v` AS SELECT JSON_DUALITY_OBJECT(WITH (NO INSERT, NO UPDATE, NO DELETE, NO CHECK) '_id' : `id`, 'a' : `a` WITH (UPDATE, CHECK)) FROM `t`
-- case
CREATE JSON DUALITY VIEW `v` AS SELECT JSON_DUALITY_OBJECT(WITH (NO CHECK) '_id' : `id`, 's' : `s` WITH (UPDATE)) FROM `t`
-- case
CREATE JSON DUALITY VIEW `v` AS SELECT JSON_DUALITY_OBJECT('_id' : `id`, 'items' : (SELECT JSON_ARRAYAGG(JSON_DUALITY_OBJECT(WITH (INSERT, DELETE) 'item_id' : `item_id`) ABSENT ON NULL) FROM `items` WHERE `items`.`order_id`=`t`.`id`)) FROM `t`
-- case
CREATE JSON DUALITY VIEW `v` AS SELECT JSON_DUALITY_OBJECT('_id' : `id`, 'items' : (SELECT JSON_ARRAYAGG(JSON_DUALITY_OBJECT('item_id' : `item_id`) NULL ON NULL) FROM `items` WHERE `items`.`order_id`=`t`.`id`)) FROM `t`
-- case
CREATE OR REPLACE ALGORITHM = MERGE DEFINER = `admin`@`localhost` SQL SECURITY INVOKER JSON DUALITY VIEW IF NOT EXISTS `db1`.`v` AS SELECT JSON_DUALITY_OBJECT('_id' : `id`) FROM `t`
-- case
CREATE ALGORITHM = UNDEFINED JSON RELATIONAL DUALITY VIEW `v` AS SELECT JSON_DUALITY_OBJECT('_id' : `id`) FROM `t`
-- case
CREATE DEFINER = CURRENT_USER JSON DUALITY VIEW `v` AS SELECT JSON_DUALITY_OBJECT('_id' : `id`) FROM `t`
-- case
CREATE SQL SECURITY DEFINER JSON DUALITY VIEW `v` AS SELECT JSON_DUALITY_OBJECT('_id' : `id`) FROM `t`
-- case
ALTER JSON DUALITY VIEW `v` AS SELECT JSON_DUALITY_OBJECT(WITH (UPDATE) '_id' : `id`, 'n' : `n` WITH (NO CHECK)) FROM `t`
-- case
SELECT JSON_ARRAYAGG(`a` ABSENT ON NULL),JSON_ARRAYAGG(`b` NULL ON NULL) FROM `t`
-- case
SELECT VERSION_WITH_UPDATE(),@@`version_with_update`
-- case
SELECT `relational` FROM `relational`
-- case
-- error: line 1 column 69 near "SELECT) '_id' : id) FROM t" 
-- case
-- error: line 1 column 66 near ") '_id' : id) FROM t" 
-- case
-- error: line 1 column 75 near "'_id' : id) FROM t" 
