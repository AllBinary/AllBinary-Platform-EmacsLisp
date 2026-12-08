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
;;;; package org.allbinary.input.automation.module.generic

(defclass GenericProfileCaptureWorkerFactory (JObject)
  ())

    
(defun GenericProfileCaptureWorkerFactory.jnew_0 ()
  (let ((this (make-instance 'GenericProfileCaptureWorkerFactory)))
    (GenericProfileCaptureWorkerFactory.jinit_0 this)
    this))

(defun GenericProfileCaptureWorkerFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun GenericProfileCaptureWorkerFactory.jm_getInstance_1 (l_genericProfile)
  (let (l_vector l_size l_genericProfileDataWorkerType l_index)
    (cl-block jreturn
        (setf l_vector (jm_getGenericProfileDataWorkerTypeVector_0 l_genericProfile))
        (setf l_size (jm_size_0 l_vector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_genericProfileDataWorkerType (jm_get_1 l_vector l_index))
            (if (eq l_genericProfileDataWorkerType (GenericProfileDataWorkerType.jstatic_SCREEN_CAPTURE))
                (progn
                (cl-return-from jreturn (ScreenCaptureImagesWorker.jnew_0)))
                (if (eq l_genericProfileDataWorkerType (GenericProfileDataWorkerType.jstatic_SAVED_CAPTURE))
                (progn
                (cl-return-from jreturn (SavedCaptureImagesWorker.jnew_1 l_genericProfileDataWorkerType))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (JR.throw (JR.newException "Exception" "No CaptureWorkerInterface specified in GenericProfile")))))


(JR.classPackage "GenericProfileCaptureWorkerFactory" "org.allbinary.input.automation.module.generic")

