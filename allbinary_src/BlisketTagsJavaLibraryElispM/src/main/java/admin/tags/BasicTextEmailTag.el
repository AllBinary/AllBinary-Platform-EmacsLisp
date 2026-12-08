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

(defclass BasicTextEmailTag (CustomTagSupport)
  ((f_logUtil :initform nil)
   (f_subject :initform nil)
   (f_body :initform nil)))

    
(defun BasicTextEmailTag.jnew_0 ()
  (let ((this (make-instance 'BasicTextEmailTag)))
    (BasicTextEmailTag.jinit_0 this)
    this))

(defun BasicTextEmailTag.jinit_0 (this)
  (JR.superInit "CustomTagSupport" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_setSubject_1) (cl-defgeneric jm_setSubject_1 (this p1)))
(cl-defmethod jm_setSubject_1 ((this BasicTextEmailTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_subject) l_value))))

    
(unless (fboundp 'jm_setBody_1) (cl-defgeneric jm_setBody_1 (this p1)))
(cl-defmethod jm_setBody_1 ((this BasicTextEmailTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_body) l_value))))

    
(unless (fboundp 'jm_send_0) (cl-defgeneric jm_send_0 (this)))
(cl-defmethod jm_send_0 ((this BasicTextEmailTag))
  (let (l_propertiesHashMap l_anyType l_method l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_propertiesHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (jm_put_2 l_propertiesHashMap "Subject" (JR.lexicalField this 'f_subject))
            (jm_put_2 l_propertiesHashMap "Body" (JR.lexicalField this 'f_body))
            (setf l_anyType (jm_getInstance_2 (BasicTextEmailHelperFactory.jnew_0) l_propertiesHashMap (JR.lexicalField this 'f_pageContext)))
            (setf l_method (jm_getMethod_2 (JR.className l_anyType) "send" nil))
            (jm_invoke_2 l_method l_anyType nil)
            (cl-return-from jreturn "Email Sent")) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to Send Email.")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "send()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_doStartTag_0) (cl-defgeneric jm_doStartTag_0 (this)))
(cl-defmethod jm_doStartTag_0 ((this BasicTextEmailTag))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) (jm_send_0 this))
            (cl-return-from jreturn (CustomTagSupport.jstatic_SKIP_BODY))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (CustomTagSupport.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "BasicTextEmailTag" "CustomTagSupport")


(JR.classPackage "BasicTextEmailTag" "admin.tags")

