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
;;;; package tags

(defclass XmlValidationTransformTag (TransformTag)
  ((f_logUtil :initform nil)))

    
(defun XmlValidationTransformTag.jnew_0 ()
  (let ((this (make-instance 'XmlValidationTransformTag)))
    (XmlValidationTransformTag.jinit_0 this)
    this))

(defun XmlValidationTransformTag.jinit_0 (this)
  (JR.superInit "TransformTag" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this XmlValidationTransformTag))
  (let (l_helperClass l_method l_result)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_helperClass (JR.className (jm_getHelper_0 this)))
            (setf l_method (jm_getMethod_2 l_helperClass (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) nil))
            (setf l_result (jm_invoke_2 l_method (jm_getHelper_0 this) nil))
            (cl-return-from jreturn (jm_booleanValue_0 l_result))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_doStartTag_0) (cl-defgeneric jm_doStartTag_0 (this)))
(cl-defmethod jm_doStartTag_0 ((this XmlValidationTransformTag))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_setHelper_0 this)
            (if (jm_isValid_0 this)
                (progn
                (JR.superCall (quote TransformTag) (function jm_doStartTag_0) this)
                (cl-return-from jreturn (JR.lexicalField this 'f_EVAL_BODY_INCLUDE)))
                (progn
                (JR.superCall (quote TransformTag) (function jm_doStartTag_0) this)
                (cl-return-from jreturn (JR.lexicalField this 'f_SKIP_BODY))))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (TransformTag.jstatic_SKIP_BODY))))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (TransformTag.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "XmlValidationTransformTag" "TransformTag")


(JR.classPackage "XmlValidationTransformTag" "tags")

