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
;;;; package views.generic.basket

(defclass BasketView (HttpStoreComponentView)
  ((f_logUtil :initform nil)
   (f_request :initform nil)))

(JR.registerInterfaces (quote BasketView) (quote (DomNodeInterface )))

    
(defun BasketView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'BasketView)))
    (BasketView.jinit_1 this l_transformInfoInterface)
    this))

(defun BasketView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HttpStoreComponentView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
     nil)
        (setf (JR.lexicalField this 'f_request) (jm_getRequest_0 (jm_getPageContext_0 this)))))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this BasketView) l_document)
  (let (l_inventoryEntity l_basketInterface l_basketNode l_itemsAndNumberInBasket l_numberOfResults l_items l_productArray l_size l_product l_itemInterface l_basicItemView l_node l_numberInBasket l_itemPrice l_itemTotal l_index l_totalNumberNode l_totalNumberTextNode l_totalWeightNode l_totalWeightTextNode l_subTotalNode l_subTotalTextNode)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_inventoryEntity (jm_getInventoryEntityInstance_0 (InventoryEntityFactory.jm_getInstance_0)))
            (setf l_basketInterface (jm_getBasket_0 (jm_getOrder_0 (jm_getWeblisketSession_0 this))))
            (setf l_basketNode (jm_createElement_1 l_document (BasketData.jstatic_BASKET)))
            (setf l_itemsAndNumberInBasket (jm_getItems_0 l_basketInterface))
            (setf l_numberOfResults 1)
            (setf l_items (jm_keySet_0 l_itemsAndNumberInBasket))
            (setf l_productArray (jm_toArray_0 l_items))
            (setf l_size (length l_productArray))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_product (JR.newString (aref l_productArray l_index)))
                (setf l_itemInterface (jm_getItem_1 l_inventoryEntity l_product))
                (if (not (null l_itemInterface))
                    (progn
                    (setf l_basicItemView (BasicItemView.jnew_2 l_itemInterface (BasicArrayListD.jnew_0)))
                    (setf l_node (jm_toXmlNode_1 l_basicItemView l_document))
                    (setf l_numberInBasket (JR.toString (jm_getNumberOf_1 l_basketInterface l_product)))
                    (jm_appendChild_1 l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (BasketData.jstatic_ITEMTOTALINBASKET) l_numberInBasket))
                    (setf l_itemPrice (jm_getPrice_0 l_itemInterface))
                    (setf l_itemTotal (Money.jnew_1 l_itemPrice))
                    (jm_multiply_1 l_itemTotal (jm_intValue_0 (jm_getNumberOf_1 l_basketInterface l_product)))
                    (jm_appendChild_1 l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (BasketData.jstatic_ITEMTOTAL) (jm_toString_0 l_itemTotal)))
                    (jm_appendChild_1 l_basketNode l_node))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Product Failed: " l_product) this "toXmlNode")))
                (setf l_numberOfResults (JR.i32 (+ l_numberOfResults 1))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (setf l_totalNumberNode (jm_createElement_1 l_document (SearchData.jstatic_TOTAL_NUMBER_ITEMS)))
            (setf l_totalNumberTextNode (jm_createTextNode_1 l_document (JR.toString (jm_getNumberOfItems_0 l_basketInterface))))
            (jm_appendChild_1 l_totalNumberNode l_totalNumberTextNode)
            (setf l_totalWeightNode (jm_createElement_1 l_document (BasketData.jstatic_TOTALWEIGHT)))
            (setf l_totalWeightTextNode (jm_createTextNode_1 l_document (JR.toString (jm_getTotalWeight_0 l_basketInterface))))
            (jm_appendChild_1 l_totalWeightNode l_totalWeightTextNode)
            (setf l_subTotalNode (jm_createElement_1 l_document (BasketData.jstatic_SUBTOTAL)))
            (setf l_subTotalTextNode (jm_createTextNode_1 l_document (JR.toString (jm_getSubTotal_0 l_basketInterface))))
            (jm_appendChild_1 l_subTotalNode l_subTotalTextNode)
            (jm_appendChild_1 l_basketNode l_totalNumberNode)
            (jm_appendChild_1 l_basketNode l_totalWeightNode)
            (jm_appendChild_1 l_basketNode l_subTotalNode)
            (cl-return-from jreturn l_basketNode)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_XSLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "toXmlNode" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_addDomNodeInterfaces_0) (cl-defgeneric jm_addDomNodeInterfaces_0 (this)))
(cl-defmethod jm_addDomNodeInterfaces_0 ((this BasketView))
  (let ()
    (cl-block jreturn
        (jm_addDomNodeInterface_1 this this))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this BasketView))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_addDomNodeInterfaces_0 this)
            (cl-return-from jreturn (JR.superCall (quote HttpStoreComponentView) (function jm_view_0) this))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "view()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "BasketView" "HttpStoreComponentView")
(JR.inheritStatics "BasketView" "DomNodeInterface")


(JR.classPackage "BasketView" "views.generic.basket")

