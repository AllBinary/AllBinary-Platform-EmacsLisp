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
;;;; package admin.taghelpers

(defclass BasketRequestHelper (TagHelper)
  ((f_logUtil :initform nil)
   (f_basicItemData :initform nil)
   (f_weblisketSession :initform nil)
   (f_storeFrontInterface :initform nil)
   (f_propertiesHashMap :initform nil)
   (f_pageContext :initform nil)
   (f_request :initform nil)
   (f_id :initform nil)
   (f_num :initform nil)
   (f_MAX :initform 0)))

    
(defun BasketRequestHelper.jnew_2 (l_propertiesHashMap l_pageContext)
  (let ((this (make-instance 'BasketRequestHelper)))
    (BasketRequestHelper.jinit_2 this l_propertiesHashMap l_pageContext)
    this))

(defun BasketRequestHelper.jinit_2 (this l_propertiesHashMap l_pageContext)
  (JR.superInit "TagHelper" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicItemData) (BasicItemData.jm_getInstance_0))
    
    
    
    
    
    
    
    (setf (slot-value this 'f_MAX) 200)
  (let (l_storeName)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_propertiesHashMap) l_propertiesHashMap)
        (setf (JR.lexicalField this 'f_pageContext) l_pageContext)
        (setf (JR.lexicalField this 'f_request) (jm_getRequest_0 l_pageContext))
        (setf l_storeName (jm_get_1 l_propertiesHashMap (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)))
        (if (not (null l_storeName))
            (progn
            (setf (JR.lexicalField this 'f_storeFrontInterface) (StoreFrontFactory.jm_getInstance_1 l_storeName)))
            (progn
            (setf (JR.lexicalField this 'f_storeFrontInterface) (StoreFront.jnew_0))))
        (setf (JR.lexicalField this 'f_weblisketSession) (WeblisketSession.jnew_2 l_propertiesHashMap l_pageContext))
        (jm_getFormData_0 this)))
  this)

    
(unless (fboundp 'jm_getFormData_0) (cl-defgeneric jm_getFormData_0 (this)))
(cl-defmethod jm_getFormData_0 ((this BasketRequestHelper))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_id) (jm_getParameter_1 (JR.lexicalField this 'f_request) (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID)))
        (setf (JR.lexicalField this 'f_num) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasketData.jstatic_ITEMTOTALINBASKET))))))

    
(unless (fboundp 'jm_addItemToBasket_0) (cl-defgeneric jm_addItemToBasket_0 (this)))
(cl-defmethod jm_addItemToBasket_0 ((this BasketRequestHelper))
  (let (l_basket)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (and (not (null (JR.lexicalField this 'f_id))) (not (null (JR.lexicalField this 'f_num))))
                (progn
                (setf l_basket (jm_getBasket_0 (jm_getOrder_0 (JR.lexicalField this 'f_weblisketSession))))
                (if (null (jm_getItem_1 (jm_getInventoryEntityInstance_0 (InventoryEntityFactory.jm_getInstance_0)) (JR.lexicalField this 'f_id)))
                    (progn
                    (cl-return-from jreturn nil)))
                (jm_addItem_2 l_basket (JR.lexicalField this 'f_id) (JR.lexicalField this 'f_num))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Successfully added item to Basket" this "addItemToBasket()")))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "addItemToBasket()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_removeItemFromBasket_0) (cl-defgeneric jm_removeItemFromBasket_0 (this)))
(cl-defmethod jm_removeItemFromBasket_0 ((this BasketRequestHelper))
  (let (l_basket)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (not (null (JR.lexicalField this 'f_id)))
                (progn
                (setf l_basket (jm_getBasket_0 (jm_getOrder_0 (JR.lexicalField this 'f_weblisketSession))))
                (jm_removeItem_1 l_basket (JR.lexicalField this 'f_id))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Successfully removed item from Basket" this "removeItemFromBasket()")))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "removeItemFromBasket()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_adjustBasket_0) (cl-defgeneric jm_adjustBasket_0 (this)))
(cl-defmethod jm_adjustBasket_0 ((this BasketRequestHelper))
  (let (l_basket)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_basket (jm_getBasket_0 (jm_getOrder_0 (JR.lexicalField this 'f_weblisketSession))))
            (if (and (not (null (JR.lexicalField this 'f_id))) (not (null (JR.lexicalField this 'f_num))))
                (progn
                (jm_adjustItem_2 l_basket (JR.lexicalField this 'f_id) (JR.lexicalField this 'f_num))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Successfull Adjusted Basket" this "adjustBasket()")))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "adjustBasket()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "BasketRequestHelper" "TagHelper")


(JR.classPackage "BasketRequestHelper" "admin.taghelpers")

