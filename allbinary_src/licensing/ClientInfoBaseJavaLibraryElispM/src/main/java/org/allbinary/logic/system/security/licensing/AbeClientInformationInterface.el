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

(defclass AbeClientInformationInterface (JObject)
  ())

(defun AbeClientInformationInterface.jnew_0 ()
  (let ((this (make-instance 'AbeClientInformationInterface)))
    (AbeClientInformationInterface.jinit_0 this)
    this))

(defun AbeClientInformationInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this AbeClientInformationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "init")))

    
(unless (fboundp 'jm_getOperatingSystemInterface_0) (cl-defgeneric jm_getOperatingSystemInterface_0 (this)))
(cl-defmethod jm_getOperatingSystemInterface_0 ((this AbeClientInformationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getOperatingSystemInterface")))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this AbeClientInformationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getName")))

    
(unless (fboundp 'jm_getSpecialName_0) (cl-defgeneric jm_getSpecialName_0 (this)))
(cl-defmethod jm_getSpecialName_0 ((this AbeClientInformationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSpecialName")))

    
(unless (fboundp 'jm_getVersion_0) (cl-defgeneric jm_getVersion_0 (this)))
(cl-defmethod jm_getVersion_0 ((this AbeClientInformationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getVersion")))

    
(unless (fboundp 'jm_getLicenseId_0) (cl-defgeneric jm_getLicenseId_0 (this)))
(cl-defmethod jm_getLicenseId_0 ((this AbeClientInformationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getLicenseId")))

    
(unless (fboundp 'jm_getLicenseServers_0) (cl-defgeneric jm_getLicenseServers_0 (this)))
(cl-defmethod jm_getLicenseServers_0 ((this AbeClientInformationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getLicenseServers")))

    
(unless (fboundp 'jm_getLicenseServer_1) (cl-defgeneric jm_getLicenseServer_1 (this p1)))
(cl-defmethod jm_getLicenseServer_1 ((this AbeClientInformationInterface) l_index)
  (JR.throw (JR.newException "AbstractMethodError" "getLicenseServer")))

    
(unless (fboundp 'jm_getNumberOfLicenseServers_0) (cl-defgeneric jm_getNumberOfLicenseServers_0 (this)))
(cl-defmethod jm_getNumberOfLicenseServers_0 ((this AbeClientInformationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getNumberOfLicenseServers")))

    
(unless (fboundp 'jm_toHashtable_0) (cl-defgeneric jm_toHashtable_0 (this)))
(cl-defmethod jm_toHashtable_0 ((this AbeClientInformationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "toHashtable")))

    
(unless (fboundp 'jm_isSameId_1) (cl-defgeneric jm_isSameId_1 (this p1)))
(cl-defmethod jm_isSameId_1 ((this AbeClientInformationInterface) l_alicenseId)
  (JR.throw (JR.newException "AbstractMethodError" "isSameId")))

    
(unless (fboundp 'jm_isLargerOrDifferentServerList_1) (cl-defgeneric jm_isLargerOrDifferentServerList_1 (this p1)))
(cl-defmethod jm_isLargerOrDifferentServerList_1 ((this AbeClientInformationInterface) l_vector)
  (JR.throw (JR.newException "AbstractMethodError" "isLargerOrDifferentServerList")))

    
(unless (fboundp 'jm_isHardSale_0) (cl-defgeneric jm_isHardSale_0 (this)))
(cl-defmethod jm_isHardSale_0 ((this AbeClientInformationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isHardSale")))

    
(unless (fboundp 'jm_toShortString_0) (cl-defgeneric jm_toShortString_0 (this)))
(cl-defmethod jm_toShortString_0 ((this AbeClientInformationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "toShortString")))


(JR.classPackage "AbeClientInformationInterface" "org.allbinary.logic.system.security.licensing")

