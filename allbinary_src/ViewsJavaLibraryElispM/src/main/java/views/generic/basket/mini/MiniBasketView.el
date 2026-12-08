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
;;;; package views.generic.basket.mini

(defclass MiniBasketView (HttpStoreComponentView)
  ((f_logUtil :initform nil)))

(JR.registerInterfaces (quote MiniBasketView) (quote (DomNodeInterface )))

    
(defun MiniBasketView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'MiniBasketView)))
    (MiniBasketView.jinit_1 this l_transformInfoInterface)
    this))

(defun MiniBasketView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HttpStoreComponentView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this MiniBasketView) l_document)
  (let (l_basketInterface l_basketNode l_totalNumberNode l_totalNumberTextNode l_totalWeightNode l_totalWeightTextNode l_subTotalNode l_subTotalTextNode)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_basketInterface (jm_getBasket_0 (jm_getOrder_0 (jm_getWeblisketSession_0 this))))
            (setf l_basketNode (jm_createElement_1 l_document (BasketData.jstatic_BASKET)))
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
(cl-defmethod jm_addDomNodeInterfaces_0 ((this MiniBasketView))
  (let ()
    (cl-block jreturn
        (jm_addDomNodeInterface_1 this this))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this MiniBasketView))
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
(JR.inheritStatics "MiniBasketView" "HttpStoreComponentView")
(JR.inheritStatics "MiniBasketView" "DomNodeInterface")


(JR.classPackage "MiniBasketView" "views.generic.basket.mini")

