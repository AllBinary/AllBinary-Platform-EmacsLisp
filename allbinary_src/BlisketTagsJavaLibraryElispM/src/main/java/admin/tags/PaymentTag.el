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

(defclass PaymentTag (TableTag)
  ((f_logUtil :initform nil)
   (f_storeName :initform nil)
   (f_propertiesHashMap :initform nil)))

    
(defun PaymentTag.jnew_0 ()
  (let ((this (make-instance 'PaymentTag)))
    (PaymentTag.jinit_0 this)
    this))

(defun PaymentTag.jinit_0 (this)
  (JR.superInit "TableTag" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (jm_setTagHelperFactory_1 this (PaymentHelperFactory.jnew_0))
        (jm_setTagRequestHelperFactory_1 this (PaymentHelperFactory.jnew_0))))
  this)

    
(unless (fboundp 'jm_setStoreName_1) (cl-defgeneric jm_setStoreName_1 (this p1)))
(cl-defmethod jm_setStoreName_1 ((this PaymentTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_storeName) l_value))))

    
(unless (fboundp 'jm_select_0) (cl-defgeneric jm_select_0 (this)))
(cl-defmethod jm_select_0 ((this PaymentTag))
  (let (l_anyType l_addressHelperClass l_method l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (PaymentHelperFactory.jnew_0) (jm_getPropertiesHashMap_0 this) (JR.lexicalField this 'f_pageContext)))
            (setf l_addressHelperClass (JR.className l_anyType))
            (setf l_method (jm_getMethod_2 l_addressHelperClass "select" nil))
            (setf l_result (jm_invoke_2 l_method l_anyType nil))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to select Payment")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "selectPayment()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_doStartTag_0) (cl-defgeneric jm_doStartTag_0 (this)))
(cl-defmethod jm_doStartTag_0 ((this PaymentTag))
  (let (l_output)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_isEnabled_0 this)
                (progn
                (setf (JR.lexicalField this 'f_propertiesHashMap) (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
                (jm_put_2 (JR.lexicalField this 'f_propertiesHashMap) (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME) (JR.lexicalField this 'f_storeName))
                (if (not (null (jm_getCommand_0 this)))
                    (progn
                    (if (= (jm_compareTo_1 (jm_getCommand_0 this) (PaymentData.jstatic_SELECT)) 0)
                        (progn
                        (setf l_output (jm_select_0 this))
                        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGEXTRAOUTPUT))
                            (progn
                            (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) (JR.concat l_output "<br />"))))
                        (cl-return-from jreturn (JR.lexicalField this 'f_EVAL_BODY_INCLUDE)))
                        (progn
                        (cl-return-from jreturn (JR.superCall (quote TableTag) (function jm_doStartTag_0) this))))))))
            (cl-return-from jreturn (TableTag.jstatic_SKIP_BODY))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (TableTag.jstatic_SKIP_BODY))))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (TableTag.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "PaymentTag" "TableTag")


(JR.classPackage "PaymentTag" "admin.tags")

