;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.business.user.commerce.inventory.basket

(defclass Basket (JObject)
  ((f_items :initform nil)))

(JR.registerInterfaces (quote Basket) (quote (BasketInterface Serializable )))

    
(defun Basket.jnew_0 ()
  (let ((this (make-instance 'Basket)))
    (Basket.jinit_0 this)
    this))

(defun Basket.jinit_0 (this)
    (setf (slot-value this 'f_items) (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_addItem_2) (cl-defgeneric jm_addItem_2 (this p1 p2)))
(cl-defmethod jm_addItem_2 ((this Basket) l_id l_num)
  (let (l_oldNumStr l_oldNumInt l_numInt l_newNumInt)
    (cl-block jreturn
        (if (jm_containsKey_1 (JR.lexicalField this 'f_items) l_id)
            (progn
            (setf l_oldNumStr (JR.newString (jm_get_1 (JR.lexicalField this 'f_items) l_id)))
            (setf l_oldNumInt l_oldNumStr)
            (setf l_numInt l_num)
            (setf l_newNumInt (JR.i32 (+ (jm_intValue_0 l_oldNumInt) (jm_intValue_0 l_numInt))))
            (jm_put_2 (JR.lexicalField this 'f_items) l_id (jm_toString_0 l_newNumInt)))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_items) l_id l_num))))))

    
(unless (fboundp 'jm_removeItem_1) (cl-defgeneric jm_removeItem_1 (this p1)))
(cl-defmethod jm_removeItem_1 ((this Basket) l_id)
  (let ()
    (cl-block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_items) l_id))))

    
(unless (fboundp 'jm_adjustItem_2) (cl-defgeneric jm_adjustItem_2 (this p1 p2)))
(cl-defmethod jm_adjustItem_2 ((this Basket) l_id l_num)
  (let ()
    (cl-block jreturn
        (if (> (jm_intValue_0 l_num) 0)
            (progn
            (jm_put_2 (JR.lexicalField this 'f_items) l_id l_num))
            (progn
            (jm_remove_1 (JR.lexicalField this 'f_items) l_id))))))

    
(unless (fboundp 'jm_getTotalWeight_0) (cl-defgeneric jm_getTotalWeight_0 (this)))
(cl-defmethod jm_getTotalWeight_0 ((this Basket))
  (let (l_itemsAndNumberInBasket l_totalWeight l_items l_product l_weightFloat l_itemArray l_size l_index)
    (cl-block jreturn
        (setf l_itemsAndNumberInBasket (jm_getItems_0 this))
        (setf l_totalWeight (Money.jnew_0))
        (if (> (jm_size_0 l_itemsAndNumberInBasket) 0)
            (progn
            (setf l_items (jm_keySet_0 l_itemsAndNumberInBasket))
            (setf l_product nil)
            (setf l_weightFloat nil)
            (setf l_itemArray (jm_toArray_0 l_items))
            (setf l_size (length l_itemArray))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_product (JR.newString (aref l_itemArray l_index)))
                (setf l_weightFloat (jm_getWeight_1 (InventoryEntity.jnew_0) l_product))
                (setf l_weightFloat (* (jm_floatValue_0 (jm_getNumberOf_1 this l_product)) (jm_floatValue_0 l_weightFloat)))
                (jm_add_1 l_totalWeight (jm_toString_0 l_weightFloat)))
                    (setf l_index (JR.i32 (+ l_index 1))))))))
        (cl-return-from jreturn (jm_toString_0 l_totalWeight)))))

    
(unless (fboundp 'jm_getNumberOfItems_0) (cl-defgeneric jm_getNumberOfItems_0 (this)))
(cl-defmethod jm_getNumberOfItems_0 ((this Basket))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_size_0 (JR.lexicalField this 'f_items))))))

    
(unless (fboundp 'jm_getIds_0) (cl-defgeneric jm_getIds_0 (this)))
(cl-defmethod jm_getIds_0 ((this Basket))
  (let (l_set)
    (cl-block jreturn
        (setf l_set (jm_keySet_0 (JR.lexicalField this 'f_items)))
        (cl-return-from jreturn l_set))))

    
(unless (fboundp 'jm_getItems_0) (cl-defgeneric jm_getItems_0 (this)))
(cl-defmethod jm_getItems_0 ((this Basket))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_items)))))

    
(unless (fboundp 'jm_getNumberOf_1) (cl-defgeneric jm_getNumberOf_1 (this p1)))
(cl-defmethod jm_getNumberOf_1 ((this Basket) l_product)
  (let (l_numStr)
    (cl-block jreturn
        (setf l_numStr (jm_get_1 (JR.lexicalField this 'f_items) l_product))
        (cl-return-from jreturn l_numStr))))

    
(unless (fboundp 'jm_getSubTotal_0) (cl-defgeneric jm_getSubTotal_0 (this)))
(cl-defmethod jm_getSubTotal_0 ((this Basket))
  (let (l_itemsAndNumberInBasket l_subTotal l_items l_inventoryEntityFactory l_inventoryEntity l_itemArray l_size l_product l_itemInterface l_productTotal l_index)
    (cl-block jreturn
        (setf l_itemsAndNumberInBasket (jm_getItems_0 this))
        (setf l_subTotal (Money.jnew_0))
        (if (> (jm_size_0 l_itemsAndNumberInBasket) 0)
            (progn
            (setf l_items (jm_keySet_0 l_itemsAndNumberInBasket))
            (setf l_inventoryEntityFactory (InventoryEntityFactory.jm_getInstance_0))
            (setf l_inventoryEntity (jm_getInventoryEntityInstance_0 l_inventoryEntityFactory))
            (setf l_itemArray (jm_toArray_0 l_items))
            (setf l_size (length l_itemArray))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_product (JR.newString (aref l_itemArray l_index)))
                (setf l_itemInterface (jm_getItem_1 l_inventoryEntity l_product))
                (setf l_productTotal (jm_getPrice_0 l_itemInterface))
                (jm_multiply_1 l_productTotal (jm_intValue_0 (jm_getNumberOf_1 this l_product)))
                (jm_add_1 l_subTotal (jm_toString_0 l_productTotal)))
                    (setf l_index (JR.i32 (+ l_index 1))))))))
        (cl-return-from jreturn l_subTotal))))
(JR.inheritStatics "Basket" "BasketInterface")
(JR.inheritStatics "Basket" "Serializable")


(JR.classPackage "Basket" "org.allbinary.business.user.commerce.inventory.basket")

