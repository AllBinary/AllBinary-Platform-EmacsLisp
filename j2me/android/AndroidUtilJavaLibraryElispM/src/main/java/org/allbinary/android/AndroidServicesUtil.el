;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2019 AllBinary 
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
;;;; package org.allbinary.android

(defclass AndroidServicesUtil (JObject)
  ((f_logUtil :initform nil)
   (f_resourceUtil :initform nil)
   (f_SERVICE_LIMIT_MAX :initform 0)
   (f_IS_SERVICE_RUNNING :initform nil)
   (f_SERVICE_NOT_FOUND_RUNNING :initform nil)))

(defvar AndroidServicesUtil.jcell_instance :jnone)
(defun AndroidServicesUtil.jstatic_instance ()
  (when (eq AndroidServicesUtil.jcell_instance :jnone) (setq AndroidServicesUtil.jcell_instance nil) (setq AndroidServicesUtil.jcell_instance (AndroidServicesUtil.jnew_0)))
  AndroidServicesUtil.jcell_instance)
(defun AndroidServicesUtil.jset_instance (value) (setq AndroidServicesUtil.jcell_instance value))
(gv-define-simple-setter AndroidServicesUtil.jstatic_instance AndroidServicesUtil.jset_instance)

(defun AndroidServicesUtil.jnew_0 ()
  (let ((this (make-instance 'AndroidServicesUtil)))
    (AndroidServicesUtil.jinit_0 this)
    this))

(defun AndroidServicesUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_resourceUtil) (ResourceUtil.jm_getInstance_0))
    (setf (slot-value this 'f_SERVICE_LIMIT_MAX) 1000)
    (setf (slot-value this 'f_IS_SERVICE_RUNNING) "isServiceRunning")
    (setf (slot-value this 'f_SERVICE_NOT_FOUND_RUNNING) "Service not found Running: ")
  this)

    
(defun AndroidServicesUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AndroidServicesUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_isServiceRunning_1) (cl-defgeneric jm_isServiceRunning_1 (this p1)))
(cl-defmethod jm_isServiceRunning_1 ((this AndroidServicesUtil) l_name)
  (let (l_activityManager l_runningServicesList l_runningServiceInfo l_serviceComponent l_serviceName l_size l_index)
    (cl-block jreturn
        (setf l_activityManager (jm_getSystemService_1 (jm_getContext_0 (JR.lexicalField this 'f_resourceUtil)) (Context.jstatic_ACTIVITY_SERVICE)))
        (setf l_runningServicesList (jm_getRunningServices_1 l_activityManager (JR.lexicalField this 'f_SERVICE_LIMIT_MAX)))
        (setf l_runningServiceInfo nil)
        (setf l_serviceComponent nil)
        (setf l_serviceName nil)
        (setf l_size (jm_size_0 l_runningServicesList))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_runningServiceInfo (jm_get_1 l_runningServicesList l_index))
            (setf l_serviceComponent (slot-value l_runningServiceInfo 'f_service))
            (setf l_serviceName (jm_toString_0 l_serviceComponent))
            (if (>= (JR.indexOf l_serviceName l_name) 0)
                (progn
                (cl-return-from jreturn t))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_SERVICE_NOT_FOUND_RUNNING) l_name) this (JR.lexicalField this 'f_IS_SERVICE_RUNNING))
        (cl-return-from jreturn nil))))


(JR.classPackage "AndroidServicesUtil" "org.allbinary.android")

