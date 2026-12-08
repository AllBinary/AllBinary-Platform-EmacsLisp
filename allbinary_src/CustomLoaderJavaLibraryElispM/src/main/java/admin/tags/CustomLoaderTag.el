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

(defclass CustomLoaderTag (CustomTagSupport)
  ((f_logUtil :initform nil)
   (f_command :initform nil)
   (f_webappPath :initform nil)
   (f_propertiesHashMap :initform nil)))

    
(defun CustomLoaderTag.jnew_0 ()
  (let ((this (make-instance 'CustomLoaderTag)))
    (CustomLoaderTag.jinit_0 this)
    this))

(defun CustomLoaderTag.jinit_0 (this)
  (JR.superInit "CustomTagSupport" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_setCommand_1) (cl-defgeneric jm_setCommand_1 (this p1)))
(cl-defmethod jm_setCommand_1 ((this CustomLoaderTag) l_command)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_command) l_command))))

    
(unless (fboundp 'jm_setWebappPath_1) (cl-defgeneric jm_setWebappPath_1 (this p1)))
(cl-defmethod jm_setWebappPath_1 ((this CustomLoaderTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_webappPath) l_value))))

    
(unless (fboundp 'jm_setCustomLoaderWebappPath_0) (cl-defgeneric jm_setCustomLoaderWebappPath_0 (this)))
(cl-defmethod jm_setCustomLoaderWebappPath_0 ((this CustomLoaderTag))
  (let (l_anyType l_helperClass l_methodParams l_methodArgs l_setMethod)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (CustomLoaderHelperFactory.jnew_0) (JR.lexicalField this 'f_propertiesHashMap) (JR.lexicalField this 'f_pageContext)))
            (setf l_helperClass (JR.className l_anyType))
            (setf l_methodParams (vector (JR.className (JR.lexicalField this 'f_webappPath))))
            (setf l_methodArgs (vector (JR.lexicalField this 'f_webappPath)))
            (setf l_setMethod (jm_getMethod_2 l_helperClass "setWebappPath" l_methodParams))
            (jm_invoke_2 l_setMethod l_anyType l_methodArgs)) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "setCustomLoaderWebappPath()" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_doStartTag_0) (cl-defgeneric jm_doStartTag_0 (this)))
(cl-defmethod jm_doStartTag_0 ((this CustomLoaderTag))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG))))
            (if (not (null (JR.lexicalField this 'f_command)))
                (progn
                (setf (JR.lexicalField this 'f_propertiesHashMap) (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
                (if (= (JR.compareTo (JR.lexicalField this 'f_command) (GLOBALS2.jstatic_SET)) 0)
                    (progn
                    (jm_setCustomLoaderWebappPath_0 this)))))
            (cl-return-from jreturn (CustomTagSupport.jstatic_SKIP_BODY))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (CustomTagSupport.jstatic_SKIP_BODY))))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (CustomTagSupport.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "CustomLoaderTag" "CustomTagSupport")


(JR.classPackage "CustomLoaderTag" "admin.tags")

