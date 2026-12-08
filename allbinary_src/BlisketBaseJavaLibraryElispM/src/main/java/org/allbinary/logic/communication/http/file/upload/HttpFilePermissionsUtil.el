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

(defclass HttpFilePermissionsUtil (JObject)
  ())

(defvar HttpFilePermissionsUtil.jcell_instance :jnone)
(defun HttpFilePermissionsUtil.jstatic_instance ()
  (when (eq HttpFilePermissionsUtil.jcell_instance :jnone) (setq HttpFilePermissionsUtil.jcell_instance nil) (setq HttpFilePermissionsUtil.jcell_instance (HttpFilePermissionsUtil.jnew_0)))
  HttpFilePermissionsUtil.jcell_instance)
(defun HttpFilePermissionsUtil.jset_instance (value) (setq HttpFilePermissionsUtil.jcell_instance value))
(gv-define-simple-setter HttpFilePermissionsUtil.jstatic_instance HttpFilePermissionsUtil.jset_instance)

(defun HttpFilePermissionsUtil.jnew_0 ()
  (let ((this (make-instance 'HttpFilePermissionsUtil)))
    (HttpFilePermissionsUtil.jinit_0 this)
    this))

(defun HttpFilePermissionsUtil.jinit_0 (this)
  this)

    
(defun HttpFilePermissionsUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HttpFilePermissionsUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_create_1) (cl-defgeneric jm_create_1 (this p1)))
(cl-defmethod jm_create_1 ((this HttpFilePermissionsUtil) l_path)
  (let (l_file)
    (cl-block jreturn
        (setf l_file (AbFile.jm_createAbFileFromAbPath_1 l_path))
        (if (not (jm_isFile_0 l_file))
            (progn
            (jm_createNewFile_0 l_file))))))


(JR.classPackage "HttpFilePermissionsUtil" "org.allbinary.logic.communication.http.file.upload")

