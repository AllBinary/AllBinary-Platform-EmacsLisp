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
;;;; package org.allbinary.osgi.service

(defclass InputAutomationServiceConsumer (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_osgiServiceUtil :initform nil)
   (f_registryName :initform nil)
   (f_bundleContext :initform nil)
   (f_osgiServiceVisitorInterface :initform nil)))

    
(defun InputAutomationServiceConsumer.jnew_3 (l_registryName l_bundleContext l_osgiServiceVisitorInterface)
  (let ((this (make-instance 'InputAutomationServiceConsumer)))
    (InputAutomationServiceConsumer.jinit_3 this l_registryName l_bundleContext l_osgiServiceVisitorInterface)
    this))

(defun InputAutomationServiceConsumer.jinit_3 (this l_registryName l_bundleContext l_osgiServiceVisitorInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_osgiServiceUtil) (OSGIServiceUtil.jm_getInstance_0))
    
    
    
  (let ()
    (cl-block jreturn
        (jm_setRegistryName_1 this l_registryName)
        (jm_setBundleContext_1 this l_bundleContext)
        (jm_setOsgiServiceVisitorInterface_1 this l_osgiServiceVisitorInterface)))
  this)

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this InputAutomationServiceConsumer))
  (let (l_vector l_size l_osgiServiceInterface l_index)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
        (setf l_vector (jm_getServicesObjectVector_2 (JR.lexicalField this 'f_osgiServiceUtil) (jm_getBundleContext_0 this) (jm_getServiceReferences_0 this)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat "Processing " (JR.str (jm_size_0 l_vector))) " Services") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
        (setf l_size (jm_size_0 l_vector))
        (setf l_osgiServiceInterface nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_osgiServiceInterface (jm_get_1 l_vector l_index))
            (if (not (jm_visit_1 (jm_getOsgiServiceVisitorInterface_0 this) l_osgiServiceInterface))
                (progn
                (JR.throw (JR.newException "Exception" (JR.concat "Unable to process service: " (JR.str l_osgiServiceInterface)))))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_getServiceReferences_0) (cl-defgeneric jm_getServiceReferences_0 (this)))
(cl-defmethod jm_getServiceReferences_0 ((this InputAutomationServiceConsumer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getServiceReferences_2 (jm_getBundleContext_0 this) (jm_getRegistryName_0 this) nil)))))

    
(unless (fboundp 'jm_getBundleContext_0) (cl-defgeneric jm_getBundleContext_0 (this)))
(cl-defmethod jm_getBundleContext_0 ((this InputAutomationServiceConsumer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_bundleContext)))))

    
(unless (fboundp 'jm_setBundleContext_1) (cl-defgeneric jm_setBundleContext_1 (this p1)))
(cl-defmethod jm_setBundleContext_1 ((this InputAutomationServiceConsumer) l_aBundleContext)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_bundleContext) l_aBundleContext))))

    
(unless (fboundp 'jm_getRegistryName_0) (cl-defgeneric jm_getRegistryName_0 (this)))
(cl-defmethod jm_getRegistryName_0 ((this InputAutomationServiceConsumer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_registryName)))))

    
(unless (fboundp 'jm_setRegistryName_1) (cl-defgeneric jm_setRegistryName_1 (this p1)))
(cl-defmethod jm_setRegistryName_1 ((this InputAutomationServiceConsumer) l_registryName)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_registryName) l_registryName))))

    
(unless (fboundp 'jm_getOsgiServiceVisitorInterface_0) (cl-defgeneric jm_getOsgiServiceVisitorInterface_0 (this)))
(cl-defmethod jm_getOsgiServiceVisitorInterface_0 ((this InputAutomationServiceConsumer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_osgiServiceVisitorInterface)))))

    
(unless (fboundp 'jm_setOsgiServiceVisitorInterface_1) (cl-defgeneric jm_setOsgiServiceVisitorInterface_1 (this p1)))
(cl-defmethod jm_setOsgiServiceVisitorInterface_1 ((this InputAutomationServiceConsumer) l_osgiServiceVisitorInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_osgiServiceVisitorInterface) l_osgiServiceVisitorInterface))))


(JR.classPackage "InputAutomationServiceConsumer" "org.allbinary.osgi.service")

