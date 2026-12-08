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
;;;; package tags.generic.payment

(defclass PaymentTag (StoreValidationTransformTag)
  ())

    
(defun PaymentTag.jnew_0 ()
  (let ((this (make-instance 'PaymentTag)))
    (PaymentTag.jinit_0 this)
    this))

(defun PaymentTag.jinit_0 (this)
  (JR.superInit "StoreValidationTransformTag" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_doStartTag_0) (cl-defgeneric jm_doStartTag_0 (this)))
(cl-defmethod jm_doStartTag_0 ((this PaymentTag))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_setName_1 this "Basic Payment View")
            (jm_setObjectFile_1 this "views.generic.payment.ValidationView")
            (if (not (null (jm_getCommand_0 this)))
                (progn
                (if (or (or (= (jm_compareTo_1 (jm_getCommand_0 this) (PaymentData.jstatic_VIEW)) 0) (= (jm_compareTo_1 (jm_getCommand_0 this) (PaymentData.jstatic_CHANGE)) 0)) (= (jm_compareTo_1 (jm_getCommand_0 this) (PaymentData.jstatic_ADDNEW)) 0))
                    (progn
                    nil)
                    (if (= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INSERT)) 0)
                    (progn
                    nil)
                    (if (= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DELETE)) 0)
                    (progn
                    (cl-return-from jreturn (JR.lexicalField this 'f_EVAL_BODY_INCLUDE)))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 this) (PaymentData.jstatic_SELECT)) 0)
                    (progn
                    (cl-return-from jreturn (JR.lexicalField this 'f_EVAL_BODY_INCLUDE)))
                    (progn
                    (JR.throw (JR.newException "Exception" (JR.concat "No Such View Command: " (JR.str (jm_getCommand_0 this))))))))))
                (cl-return-from jreturn (JR.superCall (quote StoreValidationTransformTag) (function jm_doStartTag_0) this))))
            (JR.throw (JR.newException "Exception" "Command Null"))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (StoreValidationTransformTag.jstatic_SKIP_BODY))))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (StoreValidationTransformTag.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "PaymentTag" "StoreValidationTransformTag")


(JR.classPackage "PaymentTag" "tags.generic.payment")

