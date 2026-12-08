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
;;;; package taghelpers

(defclass OrderHistoryHelper (TagHelper)
  ((f_logUtil :initform nil)
   (f_weblisketSession :initform nil)
   (f_storeFrontInterface :initform nil)
   (f_propertiesHashMap :initform nil)
   (f_pageContext :initform nil)
   (f_request :initform nil)
   (f_streetAddress :initform nil)
   (f_id :initform nil)
   (f_groupId :initform nil)
   (f_status :initform nil)
   (f_newStatus :initform nil)))

    
(defun OrderHistoryHelper.jnew_2 (l_propertiesHashMap l_pageContext)
  (let ((this (make-instance 'OrderHistoryHelper)))
    (OrderHistoryHelper.jinit_2 this l_propertiesHashMap l_pageContext)
    this))

(defun OrderHistoryHelper.jinit_2 (this l_propertiesHashMap l_pageContext)
  (JR.superInit "TagHelper" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
  (let (l_storeName)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_propertiesHashMap) l_propertiesHashMap)
        (setf (JR.lexicalField this 'f_pageContext) l_pageContext)
        (setf (JR.lexicalField this 'f_request) (jm_getRequest_0 l_pageContext))
        (setf l_storeName (jm_get_1 l_propertiesHashMap (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)))
        (setf (JR.lexicalField this 'f_newStatus) (jm_get_1 l_propertiesHashMap (OrderHistoryData.jstatic_STATUS)))
        (if (not (null l_storeName))
            (progn
            (setf (JR.lexicalField this 'f_storeFrontInterface) (StoreFrontFactory.jm_getInstance_1 l_storeName))))
        (jm_getFormData_0 this)))
  this)

    
(unless (fboundp 'jm_getFormData_0) (cl-defgeneric jm_getFormData_0 (this)))
(cl-defmethod jm_getFormData_0 ((this OrderHistoryHelper))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_id) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderData.jstatic_ID)))
        (setf (JR.lexicalField this 'f_groupId) (jm_getParameter_1 (JR.lexicalField this 'f_request) (ShippingMethodData.jstatic_GROUP)))
        (if (null (JR.lexicalField this 'f_newStatus))
            (progn
            (setf (JR.lexicalField this 'f_newStatus) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_STATUS))))))))

    
(unless (fboundp 'jm_setOrderStatus_0) (cl-defgeneric jm_setOrderStatus_0 (this)))
(cl-defmethod jm_setOrderStatus_0 ((this OrderHistoryHelper))
  (let (l_success l_orderReviewInterface l_status l_orderHistoryEntityInterface l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success (JR.concat "Status successfully set to: " (JR.lexicalField this 'f_status)))
            (setf l_orderReviewInterface (OrderHistoryFactory.jm_getInstance_1 (JR.lexicalField this 'f_id)))
            (setf l_status (jm_getStatus_0 l_orderReviewInterface))
            (if (= (JR.compareTo l_status (OrderHistoryData.jstatic_CANCELLED)) 0)
                (progn
                (cl-return-from jreturn (JR.concat (JR.concat "Order " (JR.lexicalField this 'f_id)) " Already Cancelled<br/>")))
                (if (= (JR.compareTo l_status (OrderHistoryData.jstatic_SHIPPED)) 0)
                (progn
                (cl-return-from jreturn (JR.concat (JR.concat "Order " (JR.lexicalField this 'f_id)) " Already Shipped. You can't cancel a shipped order.<br/>")))
                (if (= (JR.compareTo l_status (OrderHistoryData.jstatic_PREPROCESSING)) 0)
                (progn
                (cl-return-from jreturn (JR.concat (JR.concat "Order " (JR.lexicalField this 'f_id)) " has been cancelled.<br/>")))
                (if (= (JR.compareTo l_status (OrderHistoryData.jstatic_PARTIALLYSHIPPED)) 0)
                (progn
                (cl-return-from jreturn (JR.concat (JR.concat "Order " (JR.lexicalField this 'f_id)) " Partially Shipped. You can cancel unshipped items, but not the whole order.<br/>")))
                (if (= (JR.compareTo l_status (OrderHistoryData.jstatic_PROCESSING)) 0)
                (progn
                (setf l_orderHistoryEntityInterface (OrderHistoryEntityFactory.jm_getInstance_0))
                (jm_setStatus_2 l_orderHistoryEntityInterface (JR.lexicalField this 'f_id) (JR.lexicalField this 'f_newStatus))
                (cl-return-from jreturn (JR.concat (JR.concat "Order " (JR.lexicalField this 'f_id)) " has been cancelled.<br/>"))))))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "setOrderStatus()")))
            (cl-return-from jreturn "Error Setting Order Status")) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to set order status")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "setOrderStatus()" l_e)))
            (cl-return-from jreturn (JR.concat (JR.concat (JR.concat (JR.concat l_error "<br/>") "Exception: ") (JR.str l_e)) "<br/>")))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "OrderHistoryHelper" "TagHelper")


(JR.classPackage "OrderHistoryHelper" "taghelpers")

