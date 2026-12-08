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
;;;; package org.allbinary.logic.communication.http.file.upload

(defclass FileUploadData (JObject)
  ((f_FILE :initform nil)
   (f_UPLOAD_TO_FILE_PATH :initform nil)
   (f_FILE_DATA :initform nil)))

(defvar FileUploadData.jcell_instance :jnone)
(defun FileUploadData.jstatic_instance ()
  (when (eq FileUploadData.jcell_instance :jnone) (setq FileUploadData.jcell_instance nil) (setq FileUploadData.jcell_instance (FileUploadData.jnew_0)))
  FileUploadData.jcell_instance)
(defun FileUploadData.jset_instance (value) (setq FileUploadData.jcell_instance value))
(gv-define-simple-setter FileUploadData.jstatic_instance FileUploadData.jset_instance)

(defun FileUploadData.jnew_0 ()
  (let ((this (make-instance 'FileUploadData)))
    (FileUploadData.jinit_0 this)
    this))

(defun FileUploadData.jinit_0 (this)
    (setf (slot-value this 'f_FILE) "download_file_permissions.xml")
    (setf (slot-value this 'f_UPLOAD_TO_FILE_PATH) "FILE_UPLOAD_UPLOAD_TO_FILE_PATH")
    (setf (slot-value this 'f_FILE_DATA) "FILE_UPLOAD_FILE_DATA")
  this)

    
(defun FileUploadData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FileUploadData.jstatic_instance)))))


(JR.classPackage "FileUploadData" "org.allbinary.logic.communication.http.file.upload")

