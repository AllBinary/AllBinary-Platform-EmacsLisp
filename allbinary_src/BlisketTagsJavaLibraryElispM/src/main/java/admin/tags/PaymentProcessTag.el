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

(defclass PaymentProcessTag (StoreValidationTransformTag)
  ((f_logUtil :initform nil)))

    
(defun PaymentProcessTag.jnew_0 ()
  (let ((this (make-instance 'PaymentProcessTag)))
    (PaymentProcessTag.jinit_0 this)
    this))

(defun PaymentProcessTag.jinit_0 (this)
  (JR.superInit "StoreValidationTransformTag" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this PaymentProcessTag))
  (let (l_anyType l_helperClass l_method l_result)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (PaymentProcessHelperFactory.jnew_0) (jm_getPropertiesHashMap_0 this) (JR.lexicalField this 'f_pageContext)))
            (setf l_helperClass (JR.className l_anyType))
            (setf l_method (jm_getMethod_2 l_helperClass (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) nil))
            (setf l_result (jm_invoke_2 l_method l_anyType nil))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_LICENSINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "LicensingException" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) l_e)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_doStartTag_0) (cl-defgeneric jm_doStartTag_0 (this)))
(cl-defmethod jm_doStartTag_0 ((this PaymentProcessTag))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (or (or (= (jm_compareTo_1 (jm_getCommand_0 this) (GLOBALS2.jstatic_AUTHORIZEORDEREVALBODYONERROR)) 0) (= (jm_compareTo_1 (jm_getCommand_0 this) (GLOBALS2.jstatic_AUTHORIZEORDERANDEVALBODY)) 0)) (= (jm_compareTo_1 (jm_getCommand_0 this) (GLOBALS2.jstatic_AUTHORIZEFORMEVALBODYONERROR)) 0))
                (progn
                (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) (JR.concat (JR.str (jm_process_0 this)) "<br />"))
                (if (= (jm_compareTo_1 (jm_getCommand_0 this) (GLOBALS2.jstatic_AUTHORIZEORDEREVALBODYONERROR)) 0)
                    (progn
                    (cl-return-from jreturn (JR.lexicalField this 'f_SKIP_BODY)))
                    (progn
                    (cl-return-from jreturn (JR.lexicalField this 'f_EVAL_BODY_INCLUDE)))))
                (progn
                (JR.throw (JR.newException "Exception" "No Such Payment Processing Command"))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (StoreValidationTransformTag.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "PaymentProcessTag" "StoreValidationTransformTag")


(JR.classPackage "PaymentProcessTag" "admin.tags")

