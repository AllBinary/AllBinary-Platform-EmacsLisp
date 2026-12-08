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

(defclass AbeClientLicense (JObject)
  ((f_hashtable :initform nil)
   (f_id :initform nil)
   (f_servers :initform nil)
   (f_special :initform nil)
   (f_licenseType :initform nil)))

(JR.registerInterfaces (quote AbeClientLicense) (quote (AbeLicenseInterface )))

    
(defun AbeClientLicense.jnew_1 (l_hashtable)
  (let ((this (make-instance 'AbeClientLicense)))
    (AbeClientLicense.jinit_1 this l_hashtable)
    this))

(defun AbeClientLicense.jinit_1 (this l_hashtable)
    
    
    
    
    
  (let (l_abeClientInformationData l_keyValue l_vector l_size l_index l_stringUtil l_licenseTypeString)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_hashtable) (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
        (setf l_abeClientInformationData (AbeClientInformationData.jm_getInstance_0))
        (setf l_keyValue (jm_get_1 l_hashtable (slot-value l_abeClientInformationData 'f_KEY)))
        (if (not (null l_keyValue))
            (progn
            (if (stringp l_keyValue)
                (progn
                (jm_put_2 (JR.lexicalField this 'f_hashtable) (slot-value l_abeClientInformationData 'f_KEY) l_keyValue)))))
        (setf (JR.lexicalField this 'f_id) (jm_get_1 l_hashtable (slot-value l_abeClientInformationData 'f_LICENSEID)))
        (setf l_vector (jm_get_1 l_hashtable (slot-value l_abeClientInformationData 'f_LICENSESERVERS)))
        (setf (JR.lexicalField this 'f_servers) (BasicArrayListD.jnew_0))
        (setf l_size (jm_size_0 l_vector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (jm_add_1 (JR.lexicalField this 'f_servers) (jm_get_1 l_vector l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (jm_setSpecial_1 this (jm_getNonNull_1 l_stringUtil (jm_get_1 l_hashtable (slot-value l_abeClientInformationData 'f_SPECIAL))))
        (setf l_licenseTypeString (jm_getNonNull_1 l_stringUtil (jm_get_1 l_hashtable (slot-value l_abeClientInformationData 'f_LICENSE_TYPE))))
        (setf (JR.lexicalField this 'f_licenseType) (jm_getInstance_1 (LicenseTypeFactory.jm_getInstance_0) l_licenseTypeString))))
  this)

    
(defun AbeClientLicense.jm_hasRequiredKeys_1 (l_resultHashtable)
  (let (l_abeClientInformationData)
    (cl-block jreturn
        (setf l_abeClientInformationData (AbeClientInformationData.jm_getInstance_0))
        (if (and (and (and (jm_containsKey_1 l_resultHashtable (slot-value l_abeClientInformationData 'f_LICENSEID)) (jm_containsKey_1 l_resultHashtable (slot-value l_abeClientInformationData 'f_LICENSESERVERS))) (jm_containsKey_1 l_resultHashtable (slot-value l_abeClientInformationData 'f_KEY))) (jm_containsKey_1 l_resultHashtable (slot-value l_abeClientInformationData 'f_LICENSE_TYPE)))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_hasKey_0) (cl-defgeneric jm_hasKey_0 (this)))
(cl-defmethod jm_hasKey_0 ((this AbeClientLicense))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isValid_0 this)))))

    
(unless (fboundp 'jm_getKey_1) (cl-defgeneric jm_getKey_1 (this p1)))
(cl-defmethod jm_getKey_1 ((this AbeClientLicense) l_keyName)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_hashtable) l_keyName)))))

    
(unless (fboundp 'jm_getLicenseId_0) (cl-defgeneric jm_getLicenseId_0 (this)))
(cl-defmethod jm_getLicenseId_0 ((this AbeClientLicense))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_id)))))

    
(unless (fboundp 'jm_getServers_0) (cl-defgeneric jm_getServers_0 (this)))
(cl-defmethod jm_getServers_0 ((this AbeClientLicense))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_servers)))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this AbeClientLicense))
  (let (l_stringValidationUtil)
    (cl-block jreturn
        (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (if (not (jm_isEmpty_1 l_stringValidationUtil (jm_getKey_1 this (slot-value (AbeClientInformationData.jm_getInstance_0) 'f_KEY))))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this AbeClientLicense))
  (let (l_stringBuffer l_BREAK l_serverVector l_size l_nextServerString l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_BREAK "<br/>")
        (jm_append_1 l_stringBuffer "License Id: ")
        (jm_append_1 l_stringBuffer (jm_getLicenseId_0 this))
        (jm_append_1 l_stringBuffer l_BREAK)
        (jm_append_1 l_stringBuffer "Is Valid: ")
        (jm_appendboolean_1 l_stringBuffer (jm_isValid_0 this))
        (jm_append_1 l_stringBuffer l_BREAK)
        (jm_append_1 l_stringBuffer "Keys: ")
        (jm_append_1 l_stringBuffer (jm_toString_0 (JR.lexicalField this 'f_hashtable)))
        (jm_append_1 l_stringBuffer l_BREAK)
        (setf l_serverVector (jm_getServers_0 this))
        (setf l_size (jm_size_0 l_serverVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_nextServerString (jm_get_1 l_serverVector l_index))
            (jm_append_1 l_stringBuffer "Server: ")
            (jm_append_1 l_stringBuffer l_nextServerString)
            (jm_append_1 l_stringBuffer l_BREAK))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_setSpecial_1) (cl-defgeneric jm_setSpecial_1 (this p1)))
(cl-defmethod jm_setSpecial_1 ((this AbeClientLicense) l_special)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_special) l_special))))

    
(unless (fboundp 'jm_getSpecial_0) (cl-defgeneric jm_getSpecial_0 (this)))
(cl-defmethod jm_getSpecial_0 ((this AbeClientLicense))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_special)))))

    
(unless (fboundp 'jm_getLicenseType_0) (cl-defgeneric jm_getLicenseType_0 (this)))
(cl-defmethod jm_getLicenseType_0 ((this AbeClientLicense))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_licenseType)))))
(JR.inheritStatics "AbeClientLicense" "AbeLicenseInterface")


(JR.classPackage "AbeClientLicense" "org.allbinary.logic.system.security.licensing")

