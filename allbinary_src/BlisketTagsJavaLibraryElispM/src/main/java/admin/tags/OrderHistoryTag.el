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
;;;; package admin.tags

(defclass OrderHistoryTag (TableTag)
  ((f_logUtil :initform nil)
   (f_status :initform nil)))

    
(defun OrderHistoryTag.jnew_0 ()
  (let ((this (make-instance 'OrderHistoryTag)))
    (OrderHistoryTag.jinit_0 this)
    this))

(defun OrderHistoryTag.jinit_0 (this)
  (JR.superInit "TableTag" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (jm_setTagHelperFactory_1 this (OrderHistoryHelperFactory.jnew_0))
        (jm_setTagRequestHelperFactory_1 this (OrderHistoryRequestHelperFactory.jnew_0))))
  this)

    
(unless (fboundp 'jm_setStatus_1) (cl-defgeneric jm_setStatus_1 (this p1)))
(cl-defmethod jm_setStatus_1 ((this OrderHistoryTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_status) l_value))))

    
(unless (fboundp 'jm_setOrderStatus_0) (cl-defgeneric jm_setOrderStatus_0 (this)))
(cl-defmethod jm_setOrderStatus_0 ((this OrderHistoryTag))
  (let (l_request l_anyType l_helperClass l_methodParams l_method l_methodArgs l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_request (jm_getRequest_0 (JR.lexicalField this 'f_pageContext)))
            (setf l_anyType (jm_getInstance_2 (OrderHistoryRequestHelperFactory.jnew_0) (jm_getPropertiesHashMap_0 this) (JR.lexicalField this 'f_pageContext)))
            (if (null (JR.lexicalField this 'f_status))
                (progn
                (setf l_helperClass (JR.className l_anyType))
                (setf l_method (jm_getMethod_2 l_helperClass "setOrderStatus" nil))
                (setf l_result (jm_invoke_2 l_method l_anyType nil))
                (cl-return-from jreturn l_result))
                (progn
                (setf l_helperClass (JR.className l_anyType))
                (setf l_methodParams (vector (JR.className (JR.lexicalField this 'f_status))))
                (setf l_method (jm_getMethod_2 l_helperClass "setOrderStatus" l_methodParams))
                (setf l_methodArgs (vector (JR.lexicalField this 'f_status)))
                (setf l_result (jm_invoke_2 l_method l_anyType l_methodArgs))
                (cl-return-from jreturn l_result)))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to set Order Status")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "setOrderStatus()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_doStartTag_0) (cl-defgeneric jm_doStartTag_0 (this)))
(cl-defmethod jm_doStartTag_0 ((this OrderHistoryTag))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_isEnabled_0 this)
                (progn
                (if (not (null (jm_getCommand_0 this)))
                    (progn
                    (jm_put_2 (jm_getPropertiesHashMap_0 this) (OrderHistoryData.jstatic_STATUS) (JR.lexicalField this 'f_status))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 this) (OrderHistoryData.jstatic_SETSTATUS)) 0)
                        (progn
                        (jm_setOrderStatus_0 this))
                        (progn
                        (cl-return-from jreturn (JR.superCall (quote TableTag) (function jm_doStartTag_0) this))))))))
            (cl-return-from jreturn (TableTag.jstatic_SKIP_BODY))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (TableTag.jstatic_SKIP_BODY))))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (TableTag.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "OrderHistoryTag" "TableTag")


(JR.classPackage "OrderHistoryTag" "admin.tags")

