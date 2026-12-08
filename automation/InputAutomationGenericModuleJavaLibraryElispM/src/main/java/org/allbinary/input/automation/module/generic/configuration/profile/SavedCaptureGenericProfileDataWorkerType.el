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
;;;; package org.allbinary.input.automation.module.generic.configuration.profile

(defclass SavedCaptureGenericProfileDataWorkerType (GenericProfileDataWorkerType)
  ((f_path :initform nil)
   (f_lastFrame :initform 0)))

(defvar SavedCaptureGenericProfileDataWorkerType.jcell_SAVED_CAPTURE :jnone)
(defun SavedCaptureGenericProfileDataWorkerType.jstatic_SAVED_CAPTURE ()
  (when (eq SavedCaptureGenericProfileDataWorkerType.jcell_SAVED_CAPTURE :jnone) (setq SavedCaptureGenericProfileDataWorkerType.jcell_SAVED_CAPTURE nil) (setq SavedCaptureGenericProfileDataWorkerType.jcell_SAVED_CAPTURE (SavedCaptureGenericProfileDataWorkerType.jnew_3 (JR.concat "Saved " (jm_getName_0 (InputImageType.jstatic_CAPTURE))) (JR.unescape "c:\\\\share\\\\captures\\\\2\\\\") 100)))
  SavedCaptureGenericProfileDataWorkerType.jcell_SAVED_CAPTURE)
(defun SavedCaptureGenericProfileDataWorkerType.jset_SAVED_CAPTURE (value) (setq SavedCaptureGenericProfileDataWorkerType.jcell_SAVED_CAPTURE value))
(gv-define-simple-setter SavedCaptureGenericProfileDataWorkerType.jstatic_SAVED_CAPTURE SavedCaptureGenericProfileDataWorkerType.jset_SAVED_CAPTURE)

    
(defun SavedCaptureGenericProfileDataWorkerType.jnew_3 (l_name l_path l_lastFrame)
  (let ((this (make-instance 'SavedCaptureGenericProfileDataWorkerType)))
    (SavedCaptureGenericProfileDataWorkerType.jinit_3 this l_name l_path l_lastFrame)
    this))

(defun SavedCaptureGenericProfileDataWorkerType.jinit_3 (this l_name l_path l_lastFrame)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GenericProfileDataWorkerType" 1 this l_name)
    
     nil)
        (jm_setPath_1 this l_path)
        (jm_setLastFrame_1 this l_lastFrame)))
  this)

    
(unless (fboundp 'jm_getPath_0) (cl-defgeneric jm_getPath_0 (this)))
(cl-defmethod jm_getPath_0 ((this SavedCaptureGenericProfileDataWorkerType))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_path)))))

    
(unless (fboundp 'jm_setPath_1) (cl-defgeneric jm_setPath_1 (this p1)))
(cl-defmethod jm_setPath_1 ((this SavedCaptureGenericProfileDataWorkerType) l_path)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_path) l_path))))

    
(unless (fboundp 'jm_getLastFrame_0) (cl-defgeneric jm_getLastFrame_0 (this)))
(cl-defmethod jm_getLastFrame_0 ((this SavedCaptureGenericProfileDataWorkerType))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_lastFrame)))))

    
(unless (fboundp 'jm_setLastFrame_1) (cl-defgeneric jm_setLastFrame_1 (this p1)))
(cl-defmethod jm_setLastFrame_1 ((this SavedCaptureGenericProfileDataWorkerType) l_lastFrame)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_lastFrame) l_lastFrame))))
(JR.inheritStatics "SavedCaptureGenericProfileDataWorkerType" "GenericProfileDataWorkerType")


(JR.classPackage "SavedCaptureGenericProfileDataWorkerType" "org.allbinary.input.automation.module.generic.configuration.profile")

