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

(defclass PaymentGatewayTag (TableTag)
  ((f_logUtil :initform nil)))

    
(defun PaymentGatewayTag.jnew_0 ()
  (let ((this (make-instance 'PaymentGatewayTag)))
    (PaymentGatewayTag.jinit_0 this)
    this))

(defun PaymentGatewayTag.jinit_0 (this)
  (JR.superInit "TableTag" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn
        (jm_setTagHelperFactory_1 this (PaymentGatewayHelperFactory.jnew_0))
        (jm_setTagRequestHelperFactory_1 this (PaymentGatewayHelperFactory.jnew_0))))
  this)

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this PaymentGatewayTag))
  (let (l_anyType l_helperClass l_method l_result)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (PaymentGatewayHelperFactory.jnew_0) (jm_getPropertiesHashMap_0 this) (JR.lexicalField this 'f_pageContext)))
            (setf l_helperClass (JR.className l_anyType))
            (setf l_method (jm_getMethod_2 l_helperClass (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) nil))
            (setf l_result (jm_invoke_2 l_method l_anyType nil))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) "LicensingException" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) l_e)
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_doStartTag_0) (cl-defgeneric jm_doStartTag_0 (this)))
(cl-defmethod jm_doStartTag_0 ((this PaymentGatewayTag))
  (let (l_output)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_isEnabled_0 this)
                (progn
                (if (or (or (= (jm_compareTo_1 (jm_getCommand_0 this) (GLOBALS2.jstatic_AUTHORIZEORDEREVALBODYONERROR)) 0) (= (jm_compareTo_1 (jm_getCommand_0 this) (GLOBALS2.jstatic_AUTHORIZEORDERANDEVALBODY)) 0)) (= (jm_compareTo_1 (jm_getCommand_0 this) (GLOBALS2.jstatic_AUTHORIZEFORMEVALBODYONERROR)) 0))
                    (progn
                    (setf l_output (jm_process_0 this))
                    (progn
                        (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) (JR.concat l_output "<br />")))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 this) (GLOBALS2.jstatic_AUTHORIZEORDEREVALBODYONERROR)) 0)
                        (progn
                        (cl-return-from jreturn (JR.lexicalField this 'f_SKIP_BODY)))
                        (progn
                        (cl-return-from jreturn (JR.lexicalField this 'f_EVAL_BODY_INCLUDE)))))
                    (progn
                    (cl-return-from jreturn (JR.superCall (quote TableTag) (function jm_doStartTag_0) this))))))
            (cl-return-from jreturn (TableTag.jstatic_SKIP_BODY))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (TableTag.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "PaymentGatewayTag" "TableTag")


(JR.classPackage "PaymentGatewayTag" "admin.tags")

