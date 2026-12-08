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

(defclass BasketReview (JObject)
  ((f_items :initform nil)))

    
(defun BasketReview.jnew_0 ()
  (let ((this (make-instance 'BasketReview)))
    (BasketReview.jinit_0 this)
    this))

(defun BasketReview.jinit_0 (this)
    (setf (slot-value this 'f_items) (BasicArrayListD.jnew_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this BasketReview))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_addItem_1) (cl-defgeneric jm_addItem_1 (this p1)))
(cl-defmethod jm_addItem_1 ((this BasketReview) l_item)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_items) l_item))))

    
(unless (fboundp 'jm_getItems_0) (cl-defgeneric jm_getItems_0 (this)))
(cl-defmethod jm_getItems_0 ((this BasketReview))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_items)))))

    
(unless (fboundp 'jm_removeItem_1) (cl-defgeneric jm_removeItem_1 (this p1)))
(cl-defmethod jm_removeItem_1 ((this BasketReview) l_id)
  (let (l_itemArray l_size l_item l_index)
    (cl-block jreturn
        (setf l_itemArray (jm_toArray_0 (JR.lexicalField this 'f_items)))
        (setf l_size (length l_itemArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_item (aref l_itemArray l_index))
            (if (= (jm_compareTo_1 (jm_getId_0 l_item) l_id) 0)
                (progn
                (jm_remove_1 (JR.lexicalField this 'f_items) l_item))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_adjustItem_2) (cl-defgeneric jm_adjustItem_2 (this p1 p2)))
(cl-defmethod jm_adjustItem_2 ((this BasketReview) l_id l_num)
  (let (l_itemArray l_size l_item l_index)
    (cl-block jreturn
        (setf l_itemArray (jm_toArray_0 (JR.lexicalField this 'f_items)))
        (setf l_size (length l_itemArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_item (aref l_itemArray l_index))
            (if (= (jm_compareTo_1 (jm_getId_0 l_item) l_id) 0)
                (progn
                (jm_setNumber_1 l_item l_num))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_getTotalWeight_0) (cl-defgeneric jm_getTotalWeight_0 (this)))
(cl-defmethod jm_getTotalWeight_0 ((this BasketReview))
  (let (l_weightFloat l_itemArray l_size l_item l_index)
    (cl-block jreturn
        (setf l_weightFloat 0.0)
        (setf l_itemArray (jm_toArray_0 (JR.lexicalField this 'f_items)))
        (setf l_size (length l_itemArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_item (aref l_itemArray l_index))
            (setf l_weightFloat (+ l_weightFloat (jm_floatValue_0 (jm_getWeight_0 l_item)))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_weightFloat)))))

    
(unless (fboundp 'jm_getNumberOfItems_0) (cl-defgeneric jm_getNumberOfItems_0 (this)))
(cl-defmethod jm_getNumberOfItems_0 ((this BasketReview))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_size_0 (JR.lexicalField this 'f_items))))))

    
(unless (fboundp 'jm_getIds_0) (cl-defgeneric jm_getIds_0 (this)))
(cl-defmethod jm_getIds_0 ((this BasketReview))
  (let (l_idSet l_itemArray l_size l_item l_index)
    (cl-block jreturn
        (setf l_idSet (HashSet.jnew_0))
        (setf l_itemArray (jm_toArray_0 (JR.lexicalField this 'f_items)))
        (setf l_size (length l_itemArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_item (aref l_itemArray l_index))
            (jm_add_1 l_idSet (jm_getId_0 l_item)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_idSet))))

    
(unless (fboundp 'jm_getNumberOf_1) (cl-defgeneric jm_getNumberOf_1 (this p1)))
(cl-defmethod jm_getNumberOf_1 ((this BasketReview) l_id)
  (let (l_itemArray l_size l_item l_index)
    (cl-block jreturn
        (setf l_itemArray (jm_toArray_0 (JR.lexicalField this 'f_items)))
        (setf l_size (length l_itemArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_item (aref l_itemArray l_index))
            (if (= (jm_compareTo_1 (jm_getId_0 l_item) l_id) 0)
                (progn
                (cl-return-from jreturn (jm_getNumber_0 l_item)))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this BasketReview) l_document)
  (let (l_node l_itemArray l_size l_item l_index)
    (cl-block jreturn
        (setf l_node (jm_createElement_1 l_document (BasketData.jstatic_BASKET)))
        (setf l_itemArray (jm_toArray_0 (JR.lexicalField this 'f_items)))
        (setf l_size (length l_itemArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_item (aref l_itemArray l_index))
            (jm_appendChild_1 l_node (jm_toXmlNode_1 (ItemView.jnew_2 l_item (BasicArrayListD.jnew_0)) l_document)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_node))))


(JR.classPackage "BasketReview" "org.allbinary.business.user.commerce.inventory.basket")

