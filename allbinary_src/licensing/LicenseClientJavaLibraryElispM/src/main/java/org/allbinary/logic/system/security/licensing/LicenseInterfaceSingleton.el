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
;;;; package org.allbinary.logic.system.security.licensing

(defclass LicenseInterfaceSingleton (JObject)
  ())

(defvar LicenseInterfaceSingleton.jcell_licenseInterface :jnone)
(defun LicenseInterfaceSingleton.jstatic_licenseInterface ()
  (when (eq LicenseInterfaceSingleton.jcell_licenseInterface :jnone) (setq LicenseInterfaceSingleton.jcell_licenseInterface nil) (setq LicenseInterfaceSingleton.jcell_licenseInterface (AbeNoLicense.jm_getInstance_0)))
  LicenseInterfaceSingleton.jcell_licenseInterface)
(defun LicenseInterfaceSingleton.jset_licenseInterface (value) (setq LicenseInterfaceSingleton.jcell_licenseInterface value))
(gv-define-simple-setter LicenseInterfaceSingleton.jstatic_licenseInterface LicenseInterfaceSingleton.jset_licenseInterface)

(defun LicenseInterfaceSingleton.jnew_0 ()
  (let ((this (make-instance 'LicenseInterfaceSingleton)))
    (LicenseInterfaceSingleton.jinit_0 this)
    this))

(defun LicenseInterfaceSingleton.jinit_0 (this)
  this)

    
(defun LicenseInterfaceSingleton.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LicenseInterfaceSingleton.jstatic_licenseInterface)))))

    
(defun LicenseInterfaceSingleton.jm_init_1 (l_licenseInterface)
  (let ()
    (cl-block jreturn
        (if (not (null l_licenseInterface))
            (progn
            (setf (LicenseInterfaceSingleton.jstatic_licenseInterface) l_licenseInterface))))))


(JR.classPackage "LicenseInterfaceSingleton" "org.allbinary.logic.system.security.licensing")

