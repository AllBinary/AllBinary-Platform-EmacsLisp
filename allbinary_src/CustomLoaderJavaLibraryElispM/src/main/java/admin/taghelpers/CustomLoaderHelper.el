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
;;;; package admin.taghelpers

(defclass CustomLoaderHelper (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)))

    
(defun CustomLoaderHelper.jnew_2 (l_hashMap l_pageContext)
  (let ((this (make-instance 'CustomLoaderHelper)))
    (CustomLoaderHelper.jinit_2 this l_hashMap l_pageContext)
    this))

(defun CustomLoaderHelper.jinit_2 (this l_hashMap l_pageContext)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun CustomLoaderHelper.jnew_0 ()
  (let ((this (make-instance 'CustomLoaderHelper)))
    (CustomLoaderHelper.jinit_0 this)
    this))

(defun CustomLoaderHelper.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getWebappPath_0) (cl-defgeneric jm_getWebappPath_0 (this)))
(cl-defmethod jm_getWebappPath_0 ((this CustomLoaderHelper))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (URLGLOBALS.jm_getWebappPath_0))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_setWebappPath_1) (cl-defgeneric jm_setWebappPath_1 (this p1)))
(cl-defmethod jm_setWebappPath_1 ((this CustomLoaderHelper) l_path)
  (let (l_urlGlobals)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_urlGlobals (AppUrlGlobals.jnew_0))
            (jm_setWebappPath_1 l_urlGlobals l_path)
            (URLGLOBALS.jm_init_1 l_urlGlobals)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "setWebappPath()" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "CustomLoaderHelper" "admin.taghelpers")

