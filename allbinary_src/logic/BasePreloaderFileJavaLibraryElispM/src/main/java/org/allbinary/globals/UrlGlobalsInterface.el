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

(defclass UrlGlobalsInterface (JObject)
  ())

(defun UrlGlobalsInterface.jnew_0 ()
  (let ((this (make-instance 'UrlGlobalsInterface)))
    (UrlGlobalsInterface.jinit_0 this)
    this))

(defun UrlGlobalsInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getMainPath_0) (cl-defgeneric jm_getMainPath_0 (this)))
(cl-defmethod jm_getMainPath_0 ((this UrlGlobalsInterface))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))

    
(unless (fboundp 'jm_getTestHtmlPath_0) (cl-defgeneric jm_getTestHtmlPath_0 (this)))
(cl-defmethod jm_getTestHtmlPath_0 ((this UrlGlobalsInterface))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))

    
(unless (fboundp 'jm_getWebappPath_0) (cl-defgeneric jm_getWebappPath_0 (this)))
(cl-defmethod jm_getWebappPath_0 ((this UrlGlobalsInterface))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))

    
(unless (fboundp 'jm_isTestingMode_0) (cl-defgeneric jm_isTestingMode_0 (this)))
(cl-defmethod jm_isTestingMode_0 ((this UrlGlobalsInterface))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))


(JR.classPackage "UrlGlobalsInterface" "org.allbinary.globals")

