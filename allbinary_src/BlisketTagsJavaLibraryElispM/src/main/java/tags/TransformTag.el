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

(defclass TransformTag (TransformInfoTag)
  ((f_logUtil :initform nil)))

    
(defun TransformTag.jnew_0 ()
  (let ((this (make-instance 'TransformTag)))
    (TransformTag.jinit_0 this)
    this))

(defun TransformTag.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TransformInfoTag" 1 this (ViewHelperFactory.jnew_0))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))))
  this)

    
(defun TransformTag.jnew_1 (l_tagHelperFactoryInterface)
  (let ((this (make-instance 'TransformTag)))
    (TransformTag.jinit_1 this l_tagHelperFactoryInterface)
    this))

(defun TransformTag.jinit_1 (this l_tagHelperFactoryInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TransformInfoTag" 1 this l_tagHelperFactoryInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))))
  this)

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this TransformTag))
  (let (l_result)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_result (jm_invoke_2 (jm_getMethod_2 (JR.className (jm_getHelper_0 this)) "view" nil) (jm_getHelper_0 this) nil))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "view()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_doStartTag_0) (cl-defgeneric jm_doStartTag_0 (this)))
(cl-defmethod jm_doStartTag_0 ((this TransformTag))
  (let (l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.unescape "Creating with: \\n") (JR.toString (jm_getPropertiesHashMap_0 this))) this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "ViewTag Start For: ")
                (jm_append_1 l_stringBuffer (jm_getName_0 this))
                (jm_append_1 l_stringBuffer (JR.unescape "\\nViewFile: "))
                (jm_append_1 l_stringBuffer (jm_getObjectFile_0 this))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG))))
            (jm_setHelper_0 this)
            (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) (jm_view_0 this))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Tag End" this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG))))
            (cl-return-from jreturn (TransformInfoTag.jstatic_SKIP_BODY))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (TransformInfoTag.jstatic_SKIP_BODY))))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (TransformInfoTag.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "TransformTag" "TransformInfoTag")


(JR.classPackage "TransformTag" "tags")

