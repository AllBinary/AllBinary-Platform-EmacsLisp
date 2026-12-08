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
;;;; package org.allbinary.osgi

(defclass OSGIActivatorUtil (JObject)
  ())

    
(defun OSGIActivatorUtil.jnew_0 ()
  (let ((this (make-instance 'OSGIActivatorUtil)))
    (OSGIActivatorUtil.jinit_0 this)
    this))

(defun OSGIActivatorUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun OSGIActivatorUtil.jm_registerAsService_3 (l_bundleContext l_anyType l_serviceName)
  (let ()
    (cl-block jreturn
        (OSGIActivatorUtil.jm_registerAsService_4 l_bundleContext l_anyType l_serviceName (jm_createHashtable_0 (StdUtil.jm_getInstance_0))))))

    
(defun OSGIActivatorUtil.jm_registerAsService_4 (l_bundleContext l_anyType l_serviceName l_properties)
  (let (l_serviceRegistration l_serviceReference)
    (cl-block jreturn
        (setf l_serviceRegistration (jm_registerService_3 l_bundleContext l_serviceName l_anyType l_properties))
        (setf l_serviceReference (jm_getReference_0 l_serviceRegistration))
        (setf l_serviceReference (jm_getServiceReference_1 l_bundleContext l_serviceName))
        (if (eq l_serviceReference (slot-value (NullServiceReferenceFactory.jm_getInstance_0) 'f_NULL_SERVICE_REFERENCE))
            (progn
            (JR.throw (JR.newException "Exception" "No Such Service Reference")))))))


(JR.classPackage "OSGIActivatorUtil" "org.allbinary.osgi")

