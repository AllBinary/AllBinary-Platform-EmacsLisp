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

(defclass ValidationTransformTag (TransformTag)
  ((f_logUtil :initform nil)
   (f_xslFile :initform nil)
   (f_logic :initform nil)))

    
(defun ValidationTransformTag.jnew_0 ()
  (let ((this (make-instance 'ValidationTransformTag)))
    (ValidationTransformTag.jinit_0 this)
    this))

(defun ValidationTransformTag.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TransformTag" 1 this (ValidatedViewHelperFactory.jnew_0))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
     nil)
        (setf (JR.lexicalField this 'f_logic) t)))
  this)

    
(unless (fboundp 'jm_setXsl_1) (cl-defgeneric jm_setXsl_1 (this p1)))
(cl-defmethod jm_setXsl_1 ((this ValidationTransformTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_xslFile) l_value)
        (jm_setTemplateFile_1 this (JR.lexicalField this 'f_xslFile)))))

    
(unless (fboundp 'jm_setLogic_1) (cl-defgeneric jm_setLogic_1 (this p1)))
(cl-defmethod jm_setLogic_1 ((this ValidationTransformTag) l_logic)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_logic) l_logic))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this ValidationTransformTag))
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

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this ValidationTransformTag))
  (let (l_addressHelperClass l_method l_result)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_addressHelperClass (JR.className (jm_getHelper_0 this)))
            (setf l_method (jm_getMethod_2 l_addressHelperClass "validationInfo" nil))
            (setf l_result (jm_invoke_2 l_method (jm_getHelper_0 this) nil))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "validationInfo()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_doStartTag_0) (cl-defgeneric jm_doStartTag_0 (this)))
(cl-defmethod jm_doStartTag_0 ((this ValidationTransformTag))
  (let (l_stringBuffer l_request)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (setf l_request (jm_getRequest_0 (JR.lexicalField this 'f_pageContext)))
                (jm_append_1 l_stringBuffer "ValidationViewTag Start For: ")
                (jm_append_1 l_stringBuffer (jm_getName_0 this))
                (jm_append_1 l_stringBuffer (JR.unescape "\\nView FIle: "))
                (jm_append_1 l_stringBuffer (jm_getObjectFile_0 this))
                (jm_append_1 l_stringBuffer (JR.unescape "\\nRequest URI: "))
                (jm_append_1 l_stringBuffer (jm_getRequestURI_0 l_request))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG))))
            (jm_setHelper_0 this)
            (if (jm_isValid_0 this)
                (progn
                (JR.superCall (quote TransformTag) (function jm_doStartTag_0) this)
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                    (progn
                    (setf l_stringBuffer (StringMaker.jnew_0))
                    (jm_append_1 l_stringBuffer "View File: ")
                    (jm_append_1 l_stringBuffer (jm_getObjectFile_0 this))
                    (jm_append_1 l_stringBuffer (JR.unescape "\\nLogic includes body if true="))
                    (jm_appendboolean_1 l_stringBuffer (JR.lexicalField this 'f_logic))
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG))))
                (if (JR.lexicalField this 'f_logic)
                    (progn
                    (cl-return-from jreturn (TransformTag.jstatic_EVAL_BODY_INCLUDE)))
                    (progn
                    (cl-return-from jreturn (TransformTag.jstatic_SKIP_BODY)))))
                (progn
                (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) (jm_validationInfo_0 this))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                    (progn
                    (setf l_stringBuffer (StringMaker.jnew_0))
                    (jm_append_1 l_stringBuffer "View File: ")
                    (jm_append_1 l_stringBuffer (jm_getObjectFile_0 this))
                    (jm_append_1 l_stringBuffer (JR.unescape "\\nisValid()=false"))
                    (jm_append_1 l_stringBuffer (JR.unescape "\\nLogic skips body if true="))
                    (jm_appendboolean_1 l_stringBuffer (JR.lexicalField this 'f_logic))
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG))))
                (if (JR.lexicalField this 'f_logic)
                    (progn
                    (cl-return-from jreturn (TransformTag.jstatic_SKIP_BODY)))
                    (progn
                    (cl-return-from jreturn (TransformTag.jstatic_EVAL_BODY_INCLUDE))))))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (TransformTag.jstatic_SKIP_BODY))))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (TransformTag.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_doEndTag_0) (cl-defgeneric jm_doEndTag_0 (this)))
(cl-defmethod jm_doEndTag_0 ((this ValidationTransformTag))
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Tag Ended" this "doEndTag")))
        (setf (JR.lexicalField this 'f_logic) t)
        (cl-return-from jreturn (JR.superCall (quote TransformTag) (function jm_doEndTag_0) this)))))
(JR.inheritStatics "ValidationTransformTag" "TransformTag")


(JR.classPackage "ValidationTransformTag" "tags")

