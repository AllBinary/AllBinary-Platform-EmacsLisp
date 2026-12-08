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

; This is the information sent to the license server
(defclass ClientInformation (JObject)
  ((f_operatingSystemInterface :initform nil)
   (f_tsUtil :initform nil)
   (f_name :initform nil)
   (f_shortName :initform nil)
   (f_version :initform nil)
   (f_specialName :initform nil)
   (f_hardSale :initform nil)
   (f_licenseId :initform nil)
   (f_licenseServers :initform nil)))

(JR.registerInterfaces (quote ClientInformation) (quote (AbeClientInformationInterface )))

    
(defun ClientInformation.jnew_4 (l_name l_version l_specialName l_shortName)
  (let ((this (make-instance 'ClientInformation)))
    (ClientInformation.jinit_4 this l_name l_version l_specialName l_shortName)
    this))

(defun ClientInformation.jinit_4 (this l_name l_version l_specialName l_shortName)
    (setf (slot-value this 'f_operatingSystemInterface) (NoOperatingSystem.jstatic_NO_OPERATING_SYSTEM))
    (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0))
    
    
    
    
    (setf (slot-value this 'f_hardSale) t)
    (setf (slot-value this 'f_licenseId) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_licenseServers) (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name)
        (setf (JR.lexicalField this 'f_version) l_version)
        (setf (JR.lexicalField this 'f_specialName) l_specialName)
        (setf (JR.lexicalField this 'f_shortName) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) l_shortName) (slot-value (CommonSeps.jm_getInstance_0) 'f_UNDERSCORE)) l_version)))
        (jm_init_0 this)))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this ClientInformation))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getOperatingSystemInterface_0) (cl-defgeneric jm_getOperatingSystemInterface_0 (this)))
(cl-defmethod jm_getOperatingSystemInterface_0 ((this ClientInformation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_operatingSystemInterface)))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this ClientInformation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_getSpecialName_0) (cl-defgeneric jm_getSpecialName_0 (this)))
(cl-defmethod jm_getSpecialName_0 ((this ClientInformation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_specialName)))))

    
(unless (fboundp 'jm_getVersion_0) (cl-defgeneric jm_getVersion_0 (this)))
(cl-defmethod jm_getVersion_0 ((this ClientInformation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_version)))))

    
(unless (fboundp 'jm_getLicenseId_0) (cl-defgeneric jm_getLicenseId_0 (this)))
(cl-defmethod jm_getLicenseId_0 ((this ClientInformation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_licenseId)))))

    
(unless (fboundp 'jm_getLicenseServers_0) (cl-defgeneric jm_getLicenseServers_0 (this)))
(cl-defmethod jm_getLicenseServers_0 ((this ClientInformation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_licenseServers)))))

    
(unless (fboundp 'jm_getLicenseServer_1) (cl-defgeneric jm_getLicenseServer_1 (this p1)))
(cl-defmethod jm_getLicenseServer_1 ((this ClientInformation) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (slot-value (JR.lexicalField this 'f_licenseServers) 'f_objectArray) l_index)))))

    
(unless (fboundp 'jm_getNumberOfLicenseServers_0) (cl-defgeneric jm_getNumberOfLicenseServers_0 (this)))
(cl-defmethod jm_getNumberOfLicenseServers_0 ((this ClientInformation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_size_0 (JR.lexicalField this 'f_licenseServers))))))

    
(unless (fboundp 'jm_toHashtable_0) (cl-defgeneric jm_toHashtable_0 (this)))
(cl-defmethod jm_toHashtable_0 ((this ClientInformation))
  (let (l_abeClientInformationData l_genericOperatingSystem l_clientInfoHashtable l_hardwareInterface l_hardwareString)
    (cl-block jreturn
        (setf l_abeClientInformationData (AbeClientInformationData.jm_getInstance_0))
        (setf l_genericOperatingSystem (jm_getOperatingSystemInterface_0 this))
        (setf l_clientInfoHashtable (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_clientInfoHashtable (slot-value l_abeClientInformationData 'f_NAME) (JR.lexicalField this 'f_name))
        (jm_put_2 l_clientInfoHashtable (slot-value l_abeClientInformationData 'f_VERSION) (JR.lexicalField this 'f_version))
        (jm_put_2 l_clientInfoHashtable (slot-value l_abeClientInformationData 'f_SPECIALNAME) (JR.lexicalField this 'f_specialName))
        (jm_put_2 l_clientInfoHashtable (slot-value l_abeClientInformationData 'f_LICENSEID) (jm_getLicenseId_0 this))
        (jm_put_2 l_clientInfoHashtable (slot-value l_abeClientInformationData 'f_OSNAME) (jm_getName_0 l_genericOperatingSystem))
        (jm_put_2 l_clientInfoHashtable (slot-value l_abeClientInformationData 'f_OSARCH) (jm_getArch_0 l_genericOperatingSystem))
        (jm_put_2 l_clientInfoHashtable (slot-value l_abeClientInformationData 'f_OSVERSION) (jm_getVersion_0 l_genericOperatingSystem))
        (jm_put_2 l_clientInfoHashtable (slot-value l_abeClientInformationData 'f_OS) (jm_toString_0 l_genericOperatingSystem))
        (setf l_hardwareInterface (jm_getInstance_1 (SystemHardwareFactory.jm_getInstance_0) l_genericOperatingSystem))
        (setf l_hardwareString (jm_toString_0 l_hardwareInterface))
        (jm_put_2 l_clientInfoHashtable (slot-value l_abeClientInformationData 'f_HARDWARE) l_hardwareString)
        (cl-return-from jreturn l_clientInfoHashtable))))

    
(unless (fboundp 'jm_isSameId_1) (cl-defgeneric jm_isSameId_1 (this p1)))
(cl-defmethod jm_isSameId_1 ((this ClientInformation) l_alicenseId)
  (let ()
    (cl-block jreturn
        (if (= (jm_compareTo_2 (JR.lexicalField this 'f_tsUtil) (jm_getLicenseId_0 this) l_alicenseId) 0)
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_isLargerOrDifferentServerList_1) (cl-defgeneric jm_isLargerOrDifferentServerList_1 (this p1)))
(cl-defmethod jm_isLargerOrDifferentServerList_1 ((this ClientInformation) l_list)
  (let (l_size l_currentSize l_newServerName l_nextOldServerName l_index2 l_index)
    (cl-block jreturn
        (setf l_size (JR.i32 (- (jm_size_0 l_list) 1)))
        (setf l_currentSize (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_licenseServers)) 1)))
        (if (> l_size l_currentSize)
            (progn
            (cl-return-from jreturn t)))
        (progn
            (setf l_index l_size)
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_newServerName (aref (slot-value l_list 'f_objectArray) l_index))
            (progn
                (setf l_index2 l_currentSize)
                (cl-block jbreak (while (>= l_index2 0)
                    (cl-block jcontinue
                (setf l_nextOldServerName (aref (slot-value (JR.lexicalField this 'f_licenseServers) 'f_objectArray) l_index))
                (if (/= (jm_compareTo_2 (JR.lexicalField this 'f_tsUtil) l_newServerName l_nextOldServerName) 0)
                    (progn
                    (cl-return-from jreturn t))))
                    (setf l_index2 (JR.i32 (- l_index2 1)))))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_setHardSale_1) (cl-defgeneric jm_setHardSale_1 (this p1)))
(cl-defmethod jm_setHardSale_1 ((this ClientInformation) l_hardSale)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_hardSale) l_hardSale))))

    
(unless (fboundp 'jm_isHardSale_0) (cl-defgeneric jm_isHardSale_0 (this)))
(cl-defmethod jm_isHardSale_0 ((this ClientInformation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_hardSale)))))

    
(unless (fboundp 'jm_setOperatingSystemInterface_1) (cl-defgeneric jm_setOperatingSystemInterface_1 (this p1)))
(cl-defmethod jm_setOperatingSystemInterface_1 ((this ClientInformation) l_operatingSystemInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_operatingSystemInterface) l_operatingSystemInterface))))

    
(unless (fboundp 'jm_setLicenseId_1) (cl-defgeneric jm_setLicenseId_1 (this p1)))
(cl-defmethod jm_setLicenseId_1 ((this ClientInformation) l_licenseId)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_licenseId) l_licenseId))))

    
(unless (fboundp 'jm_setLicenseServers_1) (cl-defgeneric jm_setLicenseServers_1 (this p1)))
(cl-defmethod jm_setLicenseServers_1 ((this ClientInformation) l_licenseServers)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_licenseServers) l_licenseServers))))

    
(unless (fboundp 'jm_toShortString_0) (cl-defgeneric jm_toShortString_0 (this)))
(cl-defmethod jm_toShortString_0 ((this ClientInformation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_shortName)))))
(JR.inheritStatics "ClientInformation" "AbeClientInformationInterface")


(JR.classPackage "ClientInformation" "org.allbinary.logic.system.security.licensing")

