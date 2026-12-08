;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.osgi.framework

(defclass BundleContext (JObject)
  ())

(defun BundleContext.jnew_0 ()
  (let ((this (make-instance 'BundleContext)))
    (BundleContext.jinit_0 this)
    this))

(defun BundleContext.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getBundles_0) (cl-defgeneric jm_getBundles_0 (this)))
(cl-defmethod jm_getBundles_0 ((this BundleContext))
  (JR.throw (JR.newException "AbstractMethodError" "getBundles")))

    
(unless (fboundp 'jm_installBundle_1) (cl-defgeneric jm_installBundle_1 (this p1)))
(cl-defmethod jm_installBundle_1 ((this BundleContext) l_location)
  (JR.throw (JR.newException "AbstractMethodError" "installBundle")))

    
(unless (fboundp 'jm_registerService_3) (cl-defgeneric jm_registerService_3 (this p1 p2 p3)))
(cl-defmethod jm_registerService_3 ((this BundleContext) l_clazz l_service l_properties)
  (JR.throw (JR.newException "AbstractMethodError" "registerService")))

    
(unless (fboundp 'jm_getService_1) (cl-defgeneric jm_getService_1 (this p1)))
(cl-defmethod jm_getService_1 ((this BundleContext) l_reference)
  (JR.throw (JR.newException "AbstractMethodError" "getService")))

    
(unless (fboundp 'jm_getServiceReferences_2) (cl-defgeneric jm_getServiceReferences_2 (this p1 p2)))
(cl-defmethod jm_getServiceReferences_2 ((this BundleContext) l_clazz l_filter)
  (JR.throw (JR.newException "AbstractMethodError" "getServiceReferences")))

    
(unless (fboundp 'jm_getServiceReference_1) (cl-defgeneric jm_getServiceReference_1 (this p1)))
(cl-defmethod jm_getServiceReference_1 ((this BundleContext) l_clazz)
  (JR.throw (JR.newException "AbstractMethodError" "getServiceReference")))


(JR.classPackage "BundleContext" "org.osgi.framework")

