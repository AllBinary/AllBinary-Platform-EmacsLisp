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
;;;; package org.allbinary.logic.communication.http.request

(defclass AbeHttpRequestInfoData (JObject)
  ((f_HTTP_USER_AGENT :initform nil)
   (f_REMOTE_ADDRESS :initform nil)
   (f_REMOTE_HOST :initform nil)
   (f_REMOTE_HOST_BY_ADDRESS :initform nil)
   (f_REMOTE_PORT :initform nil)
   (f_REQUEST_FILE_PATH :initform nil)))

(defvar AbeHttpRequestInfoData.jcell_instance :jnone)
(defun AbeHttpRequestInfoData.jstatic_instance ()
  (when (eq AbeHttpRequestInfoData.jcell_instance :jnone) (setq AbeHttpRequestInfoData.jcell_instance nil) (setq AbeHttpRequestInfoData.jcell_instance (AbeHttpRequestInfoData.jnew_0)))
  AbeHttpRequestInfoData.jcell_instance)
(defun AbeHttpRequestInfoData.jset_instance (value) (setq AbeHttpRequestInfoData.jcell_instance value))
(gv-define-simple-setter AbeHttpRequestInfoData.jstatic_instance AbeHttpRequestInfoData.jset_instance)

    
(defun AbeHttpRequestInfoData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbeHttpRequestInfoData.jstatic_instance)))))

    
(defun AbeHttpRequestInfoData.jnew_0 ()
  (let ((this (make-instance 'AbeHttpRequestInfoData)))
    (AbeHttpRequestInfoData.jinit_0 this)
    this))

(defun AbeHttpRequestInfoData.jinit_0 (this)
    (setf (slot-value this 'f_HTTP_USER_AGENT) "HTTP_USER_AGENT")
    (setf (slot-value this 'f_REMOTE_ADDRESS) "REMOTE_ADDRESS")
    (setf (slot-value this 'f_REMOTE_HOST) "REMOTE_HOST")
    (setf (slot-value this 'f_REMOTE_HOST_BY_ADDRESS) "REMOTE_HOST_BY_ADDRESS")
    (setf (slot-value this 'f_REMOTE_PORT) "REMOTE_PORT")
    (setf (slot-value this 'f_REQUEST_FILE_PATH) "REQUEST_FILE_PATH")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "AbeHttpRequestInfoData" "org.allbinary.logic.communication.http.request")

