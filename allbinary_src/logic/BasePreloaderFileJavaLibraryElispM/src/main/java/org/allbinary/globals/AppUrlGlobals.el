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
;;;; package org.allbinary.globals

;implements
(defclass AppUrlGlobals (UrlGlobalsInterface)
  ((f_path :initform nil)))

(defvar AppUrlGlobals.jcell_NULL_APP_URL_GLOBALS :jnone)
(defun AppUrlGlobals.jstatic_NULL_APP_URL_GLOBALS ()
  (when (eq AppUrlGlobals.jcell_NULL_APP_URL_GLOBALS :jnone) (setq AppUrlGlobals.jcell_NULL_APP_URL_GLOBALS nil) (setq AppUrlGlobals.jcell_NULL_APP_URL_GLOBALS (AppUrlGlobals.jnew_0)))
  AppUrlGlobals.jcell_NULL_APP_URL_GLOBALS)
(defun AppUrlGlobals.jset_NULL_APP_URL_GLOBALS (value) (setq AppUrlGlobals.jcell_NULL_APP_URL_GLOBALS value))
(gv-define-simple-setter AppUrlGlobals.jstatic_NULL_APP_URL_GLOBALS AppUrlGlobals.jset_NULL_APP_URL_GLOBALS)

(defun AppUrlGlobals.jnew_0 ()
  (let ((this (make-instance 'AppUrlGlobals)))
    (AppUrlGlobals.jinit_0 this)
    this))

(defun AppUrlGlobals.jinit_0 (this)
  (JR.superInit "UrlGlobalsInterface" 0 this)
    (setf (slot-value this 'f_path) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
  this)

    
(unless (fboundp 'jm_isTestingMode_0) (cl-defgeneric jm_isTestingMode_0 (this)))
(cl-defmethod jm_isTestingMode_0 ((this AppUrlGlobals))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getWebappPath_0) (cl-defgeneric jm_getWebappPath_0 (this)))
(cl-defmethod jm_getWebappPath_0 ((this AppUrlGlobals))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_path)))))

    
(unless (fboundp 'jm_setWebappPath_1) (cl-defgeneric jm_setWebappPath_1 (this p1)))
(cl-defmethod jm_setWebappPath_1 ((this AppUrlGlobals) l_path)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_path) l_path)
        (if (not (or (JR.endsWith (JR.lexicalField this 'f_path) (JR.unescape "\\\\")) (JR.endsWith (JR.lexicalField this 'f_path) "/")))
            (progn
            (setf (JR.lexicalField this 'f_path) (JR.concat (JR.lexicalField this 'f_path) (JR.unescape "\\\\"))))))))

    
(unless (fboundp 'jm_getTestHtmlPath_0) (cl-defgeneric jm_getTestHtmlPath_0 (this)))
(cl-defmethod jm_getTestHtmlPath_0 ((this AppUrlGlobals))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))

    
(unless (fboundp 'jm_getMainPath_0) (cl-defgeneric jm_getMainPath_0 (this)))
(cl-defmethod jm_getMainPath_0 ((this AppUrlGlobals))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_path)))))
(JR.inheritStatics "AppUrlGlobals" "UrlGlobalsInterface")


(JR.classPackage "AppUrlGlobals" "org.allbinary.globals")

