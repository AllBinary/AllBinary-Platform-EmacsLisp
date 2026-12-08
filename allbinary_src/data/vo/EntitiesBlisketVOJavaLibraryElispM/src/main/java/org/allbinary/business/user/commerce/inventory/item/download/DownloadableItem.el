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
;;;; package org.allbinary.business.user.commerce.inventory.item.download

(defclass DownloadableItem (JObject)
  ((f_id :initform nil)
   (f_basicItemId :initform nil)
   (f_enabled :initform nil)
   (f_system :initform nil)
   (f_platform :initform nil)
   (f_specialName :initform nil)
   (f_version :initform nil)
   (f_changes :initform nil)
   (f_licenseFile :initform nil)
   (f_file :initform nil)
   (f_size :initform nil)
   (f_validTime :initform nil)
   (f_retries :initform nil)))

    
(defun DownloadableItem.jnew_1 (l_id)
  (let ((this (make-instance 'DownloadableItem)))
    (DownloadableItem.jinit_1 this l_id)
    this))

(defun DownloadableItem.jinit_1 (this l_id)
  (JR.overload (list
    (list (function DownloadableItem.jinit_1__1) (list "?" "S"))
    (list (function DownloadableItem.jinit_1__2) (list "?" "L:HashMap"))) this l_id))

(defun DownloadableItem.jinit_1__1 (this l_id)
    
    
    
    
    
    
    
    
    
    
    
    
    
  (let (l_EMPTY_STRING)
    (cl-block jreturn
        (setf l_EMPTY_STRING (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
        (setf (JR.lexicalField this 'f_id) (jm_getNext_0 (ProductIdGenerator.jnew_0)))
        (setf (JR.lexicalField this 'f_basicItemId) l_id)
        (setf (JR.lexicalField this 'f_enabled) (slot-value (EntryData.jm_getInstance_0) 'f_YES))
        (setf (JR.lexicalField this 'f_system) "Java")
        (setf (JR.lexicalField this 'f_platform) "Android")
        (setf (JR.lexicalField this 'f_specialName) l_EMPTY_STRING)
        (setf (JR.lexicalField this 'f_version) l_EMPTY_STRING)
        (setf (JR.lexicalField this 'f_changes) l_EMPTY_STRING)
        (setf (JR.lexicalField this 'f_licenseFile) l_EMPTY_STRING)
        (setf (JR.lexicalField this 'f_file) l_EMPTY_STRING)
        (setf (JR.lexicalField this 'f_size) (JR.str 0))
        (setf (JR.lexicalField this 'f_validTime) (JR.str 0))
        (setf (JR.lexicalField this 'f_retries) l_EMPTY_STRING)))
  this)

    
(defun DownloadableItem.jinit_1__2 (this l_hashMap)
    
    
    
    
    
    
    
    
    
    
    
    
    
  (let (l_value l_validTime l_totalYears l_totalMonths l_totalDays l_totalHours l_totalMinutes l_totalSeconds l_totalTime)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_id) (jm_get_1 l_hashMap (DownloadItemData.jstatic_ID)))
        (setf (JR.lexicalField this 'f_basicItemId) (jm_get_1 l_hashMap (slot-value (BasicItemData.jm_getInstance_0) 'f_ID)))
        (setf (JR.lexicalField this 'f_enabled) (jm_get_1 l_hashMap (slot-value (EntryData.jm_getInstance_0) 'f_ENABLE)))
        (setf (JR.lexicalField this 'f_system) (jm_get_1 l_hashMap (DownloadItemData.jstatic_SYSTEM)))
        (setf (JR.lexicalField this 'f_platform) (jm_get_1 l_hashMap (DownloadItemData.jstatic_PLATFORM)))
        (setf (JR.lexicalField this 'f_specialName) (jm_get_1 l_hashMap (DownloadItemData.jstatic_SPECIAL_NAME)))
        (setf (JR.lexicalField this 'f_version) (jm_get_1 l_hashMap (DownloadItemData.jstatic_VERSION)))
        (setf (JR.lexicalField this 'f_changes) (jm_get_1 l_hashMap (DownloadItemData.jstatic_CHANGES)))
        (setf (JR.lexicalField this 'f_licenseFile) (jm_get_1 l_hashMap (DownloadItemData.jstatic_LICENSE_FILE)))
        (setf (JR.lexicalField this 'f_file) (jm_get_1 l_hashMap (DownloadItemData.jstatic_FILE)))
        (setf l_value (jm_get_1 l_hashMap (DownloadItemData.jstatic_SIZE)))
        (if (not (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_value))
            (progn
            (setf (JR.lexicalField this 'f_size) l_value))
            (progn
            (setf (JR.lexicalField this 'f_size) 0)))
        (setf l_validTime (jm_get_1 l_hashMap (DownloadItemData.jstatic_VALID_TIME)))
        (if (not (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_validTime))
            (progn
            (setf (JR.lexicalField this 'f_validTime) l_validTime))
            (progn
            (setf l_totalYears (jm_get_1 l_hashMap (DownloadItemData.jstatic_VALID_TIME_YEARS)))
            (setf l_totalMonths (jm_get_1 l_hashMap (DownloadItemData.jstatic_VALID_TIME_MONTHS)))
            (setf l_totalDays (jm_get_1 l_hashMap (DownloadItemData.jstatic_VALID_TIME_DAYS)))
            (setf l_totalHours (jm_get_1 l_hashMap (DownloadItemData.jstatic_VALID_TIME_HOURS)))
            (setf l_totalMinutes (jm_get_1 l_hashMap (DownloadItemData.jstatic_VALID_TIME_MINUTES)))
            (setf l_totalSeconds (jm_get_1 l_hashMap (DownloadItemData.jstatic_VALID_TIME_SECONDS)))
            (setf l_totalTime (jm_getTotalTime_6 (TimeUtil.jm_getInstance_0) l_totalYears l_totalMonths l_totalDays l_totalHours l_totalMinutes l_totalSeconds))
            (setf (JR.lexicalField this 'f_validTime) l_totalTime)))
        (setf (JR.lexicalField this 'f_retries) (jm_get_1 l_hashMap (DownloadItemData.jstatic_RETRIES)))))
  this)

    
(unless (fboundp 'jm_toVector_0) (cl-defgeneric jm_toVector_0 (this)))
(cl-defmethod jm_toVector_0 ((this DownloadableItem))
  (let (l_calendar l_time l_values)
    (cl-block jreturn
        (setf l_calendar (Calendar.jm_getInstance_0))
        (setf l_time (jm_toString_0 (jm_getTimeInMillis_0 l_calendar)))
        (setf l_values (BasicArrayListD.jnew_0))
        (jm_add_1 l_values (jm_getId_0 this))
        (jm_add_1 l_values (JR.lexicalField this 'f_basicItemId))
        (jm_add_1 l_values (JR.lexicalField this 'f_enabled))
        (jm_add_1 l_values (jm_getSpecialName_0 this))
        (jm_add_1 l_values (jm_getVersion_0 this))
        (jm_add_1 l_values (jm_getChanges_0 this))
        (jm_add_1 l_values (jm_getSystem_0 this))
        (jm_add_1 l_values (jm_getPlatform_0 this))
        (jm_add_1 l_values (jm_getLicenseFile_0 this))
        (jm_add_1 l_values (jm_getFile_0 this))
        (jm_add_1 l_values (jm_toString_0 (jm_getSize_0 this)))
        (jm_add_1 l_values (jm_toString_0 (jm_getValidTime_0 this)))
        (jm_add_1 l_values (jm_getRetries_0 this))
        (jm_add_1 l_values l_time)
        (jm_add_1 l_values l_time)
        (cl-return-from jreturn l_values))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this DownloadableItem))
  (let (l_values l_calendar l_time)
    (cl-block jreturn
        (setf l_values (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_values (DownloadItemData.jstatic_ID) (jm_getId_0 this))
        (jm_put_2 l_values (slot-value (BasicItemData.jm_getInstance_0) 'f_ID) (JR.lexicalField this 'f_basicItemId))
        (jm_put_2 l_values (slot-value (EntryData.jm_getInstance_0) 'f_ENABLE) (JR.lexicalField this 'f_enabled))
        (jm_put_2 l_values (DownloadItemData.jstatic_SYSTEM) (jm_getSystem_0 this))
        (jm_put_2 l_values (DownloadItemData.jstatic_PLATFORM) (jm_getPlatform_0 this))
        (jm_put_2 l_values (DownloadItemData.jstatic_SPECIAL_NAME) (jm_getSpecialName_0 this))
        (jm_put_2 l_values (DownloadItemData.jstatic_VERSION) (jm_getVersion_0 this))
        (jm_put_2 l_values (DownloadItemData.jstatic_CHANGES) (jm_getChanges_0 this))
        (jm_put_2 l_values (DownloadItemData.jstatic_LICENSE_FILE) (jm_getLicenseFile_0 this))
        (jm_put_2 l_values (DownloadItemData.jstatic_FILE) (jm_getFile_0 this))
        (jm_put_2 l_values (DownloadItemData.jstatic_SIZE) (jm_toString_0 (jm_getSize_0 this)))
        (jm_put_2 l_values (DownloadItemData.jstatic_VALID_TIME) (jm_toString_0 (jm_getValidTime_0 this)))
        (jm_put_2 l_values (DownloadItemData.jstatic_RETRIES) (jm_getRetries_0 this))
        (setf l_calendar (Calendar.jm_getInstance_0))
        (setf l_time (JR.newString (jm_toString_0 (jm_getTimeInMillis_0 l_calendar))))
        (jm_put_2 l_values (slot-value (EntryData.jm_getInstance_0) 'f_LASTMODIFIED) l_time)
        (cl-return-from jreturn l_values))))

    
(unless (fboundp 'jm_getId_0) (cl-defgeneric jm_getId_0 (this)))
(cl-defmethod jm_getId_0 ((this DownloadableItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_id)))))

    
(unless (fboundp 'jm_getSystem_0) (cl-defgeneric jm_getSystem_0 (this)))
(cl-defmethod jm_getSystem_0 ((this DownloadableItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_system)))))

    
(unless (fboundp 'jm_getPlatform_0) (cl-defgeneric jm_getPlatform_0 (this)))
(cl-defmethod jm_getPlatform_0 ((this DownloadableItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_platform)))))

    
(unless (fboundp 'jm_getSpecialName_0) (cl-defgeneric jm_getSpecialName_0 (this)))
(cl-defmethod jm_getSpecialName_0 ((this DownloadableItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_specialName)))))

    
(unless (fboundp 'jm_getVersion_0) (cl-defgeneric jm_getVersion_0 (this)))
(cl-defmethod jm_getVersion_0 ((this DownloadableItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_version)))))

    
(unless (fboundp 'jm_getChanges_0) (cl-defgeneric jm_getChanges_0 (this)))
(cl-defmethod jm_getChanges_0 ((this DownloadableItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_changes)))))

    
(unless (fboundp 'jm_getLicenseFile_0) (cl-defgeneric jm_getLicenseFile_0 (this)))
(cl-defmethod jm_getLicenseFile_0 ((this DownloadableItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_licenseFile)))))

    
(unless (fboundp 'jm_getFile_0) (cl-defgeneric jm_getFile_0 (this)))
(cl-defmethod jm_getFile_0 ((this DownloadableItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_file)))))

    
(unless (fboundp 'jm_getSize_0) (cl-defgeneric jm_getSize_0 (this)))
(cl-defmethod jm_getSize_0 ((this DownloadableItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_size)))))

    
(unless (fboundp 'jm_getValidTime_0) (cl-defgeneric jm_getValidTime_0 (this)))
(cl-defmethod jm_getValidTime_0 ((this DownloadableItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_validTime)))))

    
(unless (fboundp 'jm_getRetries_0) (cl-defgeneric jm_getRetries_0 (this)))
(cl-defmethod jm_getRetries_0 ((this DownloadableItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_retries)))))


(JR.classPackage "DownloadableItem" "org.allbinary.business.user.commerce.inventory.item.download")

