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
;;;; package org.allbinary.business.user.commerce.inventory.item

(defclass BasicItem (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_basicItemData :initform nil)
   (f_itemId :initform nil)
   (f_number :initform nil)
   (f_inBaskets :initform nil)
   (f_weight :initform nil)
   (f_enabled :initform nil)
   (f_newOrUsed :initform nil)
   (f_summary :initform nil)
   (f_distributor :initform nil)
   (f_idUsedByDistributor :initform nil)
   (f_producedBy :initform nil)
   (f_productionDate :initform nil)
   (f_startProductionDate :initform nil)
   (f_description :initform nil)
   (f_keywords :initform nil)
   (f_category :initform nil)
   (f_type :initform nil)
   (f_smallImage :initform nil)
   (f_mediumImage :initform nil)
   (f_largeImage :initform nil)
   (f_price :initform nil)
   (f_comment :initform nil)
   (f_customs :initform nil)
   (f_downloads :initform nil)
   (f_groups :initform nil)
   (f_options :initform nil)
   (f_permissions :initform nil)
   (f_specials :initform nil)
   (f_downloadable :initform nil)
   (f_timeEntered :initform nil)
   (f_lastModified :initform nil)))

(JR.registerInterfaces (quote BasicItem) (quote (ItemInterface )))

    
(defun BasicItem.jnew_1 (l_itemHashMap)
  (let ((this (make-instance 'BasicItem)))
    (BasicItem.jinit_1 this l_itemHashMap)
    this))

(defun BasicItem.jinit_1 (this l_itemHashMap)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_basicItemData) (BasicItemData.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRODUCTSEARCHLOGGING))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "Constructor(HashMap)")))
        (setf (JR.lexicalField this 'f_itemId) (jm_get_1 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID)))
        (setf (JR.lexicalField this 'f_number) (jm_get_1 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_NUMBER)))
        (setf (JR.lexicalField this 'f_inBaskets) (jm_get_1 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_INBASKETS)))
        (setf (JR.lexicalField this 'f_weight) (jm_get_1 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_WEIGHT)))
        (setf (JR.lexicalField this 'f_enabled) (jm_get_1 l_itemHashMap (slot-value (EntryData.jm_getInstance_0) 'f_ENABLE)))
        (setf (JR.lexicalField this 'f_newOrUsed) (jm_get_1 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_NEWORUSED)))
        (setf (JR.lexicalField this 'f_summary) (jm_get_1 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_SUMMARY)))
        (setf (JR.lexicalField this 'f_distributor) (jm_get_1 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_DISTRIBUTOR)))
        (setf (JR.lexicalField this 'f_idUsedByDistributor) (jm_get_1 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_IDUSEDBYDISTRIBUTOR)))
        (setf (JR.lexicalField this 'f_producedBy) (jm_get_1 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_PRODUCEDBY)))
        (setf (JR.lexicalField this 'f_productionDate) (jm_get_1 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_PRODUCTIONDATE)))
        (setf (JR.lexicalField this 'f_startProductionDate) (jm_get_1 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_STARTPRODUCTIONDATE)))
        (setf (JR.lexicalField this 'f_description) (jm_get_1 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_DESCRIPTION)))
        (setf (JR.lexicalField this 'f_keywords) (jm_get_1 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_KEYWORDS)))
        (setf (JR.lexicalField this 'f_category) (jm_get_1 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_CATEGORY)))
        (setf (JR.lexicalField this 'f_type) (jm_get_1 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_TYPE)))
        (setf (JR.lexicalField this 'f_smallImage) (jm_get_1 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_SMALLIMAGE)))
        (setf (JR.lexicalField this 'f_mediumImage) (jm_get_1 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_MEDIUMIMAGE)))
        (setf (JR.lexicalField this 'f_largeImage) (jm_get_1 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_LARGEIMAGE)))
        (setf (JR.lexicalField this 'f_timeEntered) (jm_get_1 l_itemHashMap (slot-value (EntryData.jm_getInstance_0) 'f_TIMECREATED)))
        (setf (JR.lexicalField this 'f_lastModified) (jm_get_1 l_itemHashMap (slot-value (EntryData.jm_getInstance_0) 'f_LASTMODIFIED)))
        (setf (JR.lexicalField this 'f_price) (Money.jnew_1 (jm_get_1 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_PRICE))))
        (setf (JR.lexicalField this 'f_comment) (jm_get_1 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_COMMENT)))
        (setf (JR.lexicalField this 'f_customs) (jm_get_1 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_CUSTOMS)))
        (jm_setDownloads_1 this (jm_get_1 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_DOWNLOADS)))
        (setf (JR.lexicalField this 'f_groups) (jm_get_1 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_GROUPS)))
        (setf (JR.lexicalField this 'f_options) (jm_get_1 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_OPTIONS)))
        (setf (JR.lexicalField this 'f_permissions) (jm_get_1 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_PERMISSIONS)))
        (setf (JR.lexicalField this 'f_specials) (jm_get_1 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_SPECIALS)))))
  this)

    
(defun BasicItem.jnew_0 ()
  (let ((this (make-instance 'BasicItem)))
    (BasicItem.jinit_0 this)
    this))

(defun BasicItem.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_basicItemData) (BasicItemData.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
  (let (l_EMPTY)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRODUCTSEARCHLOGGING))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
        (setf l_EMPTY (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
        (setf (JR.lexicalField this 'f_itemId) (jm_getNext_0 (ProductIdGenerator.jnew_0)))
        (setf (JR.lexicalField this 'f_number) (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_ZERO))
        (setf (JR.lexicalField this 'f_inBaskets) l_EMPTY)
        (setf (JR.lexicalField this 'f_weight) l_EMPTY)
        (setf (JR.lexicalField this 'f_enabled) l_EMPTY)
        (setf (JR.lexicalField this 'f_newOrUsed) l_EMPTY)
        (setf (JR.lexicalField this 'f_summary) l_EMPTY)
        (setf (JR.lexicalField this 'f_distributor) l_EMPTY)
        (setf (JR.lexicalField this 'f_idUsedByDistributor) l_EMPTY)
        (setf (JR.lexicalField this 'f_producedBy) l_EMPTY)
        (setf (JR.lexicalField this 'f_productionDate) l_EMPTY)
        (setf (JR.lexicalField this 'f_startProductionDate) l_EMPTY)
        (setf (JR.lexicalField this 'f_description) l_EMPTY)
        (setf (JR.lexicalField this 'f_keywords) l_EMPTY)
        (setf (JR.lexicalField this 'f_category) l_EMPTY)
        (setf (JR.lexicalField this 'f_type) l_EMPTY)
        (setf (JR.lexicalField this 'f_smallImage) l_EMPTY)
        (setf (JR.lexicalField this 'f_mediumImage) l_EMPTY)
        (setf (JR.lexicalField this 'f_largeImage) l_EMPTY)
        (setf (JR.lexicalField this 'f_timeEntered) l_EMPTY)
        (setf (JR.lexicalField this 'f_lastModified) l_EMPTY)
        (setf (JR.lexicalField this 'f_price) (Money.jnew_0))
        (setf (JR.lexicalField this 'f_comment) l_EMPTY)
        (setf (JR.lexicalField this 'f_customs) l_EMPTY)
        (jm_setDownloads_1 this l_EMPTY)
        (setf (JR.lexicalField this 'f_groups) l_EMPTY)
        (setf (JR.lexicalField this 'f_options) l_EMPTY)
        (setf (JR.lexicalField this 'f_permissions) l_EMPTY)
        (setf (JR.lexicalField this 'f_specials) l_EMPTY)))
  this)

    
(unless (fboundp 'jm_setId_1) (cl-defgeneric jm_setId_1 (this p1)))
(cl-defmethod jm_setId_1 ((this BasicItem) l_itemId)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_itemId) l_itemId))))

    
(unless (fboundp 'jm_setNumber_1) (cl-defgeneric jm_setNumber_1 (this p1)))
(cl-defmethod jm_setNumber_1 ((this BasicItem) l_number)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_number) l_number))))

    
(unless (fboundp 'jm_setInBaskets_1) (cl-defgeneric jm_setInBaskets_1 (this p1)))
(cl-defmethod jm_setInBaskets_1 ((this BasicItem) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_inBaskets) l_value))))

    
(unless (fboundp 'jm_setWeight_1) (cl-defgeneric jm_setWeight_1 (this p1)))
(cl-defmethod jm_setWeight_1 ((this BasicItem) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_weight) l_value))))

    
(unless (fboundp 'jm_setNewOrUsed_1) (cl-defgeneric jm_setNewOrUsed_1 (this p1)))
(cl-defmethod jm_setNewOrUsed_1 ((this BasicItem) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_newOrUsed) l_value))))

    
(unless (fboundp 'jm_setSummary_1) (cl-defgeneric jm_setSummary_1 (this p1)))
(cl-defmethod jm_setSummary_1 ((this BasicItem) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_summary) l_value))))

    
(unless (fboundp 'jm_setDistributor_1) (cl-defgeneric jm_setDistributor_1 (this p1)))
(cl-defmethod jm_setDistributor_1 ((this BasicItem) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_distributor) l_value))))

    
(unless (fboundp 'jm_setIdUsedByDistributor_1) (cl-defgeneric jm_setIdUsedByDistributor_1 (this p1)))
(cl-defmethod jm_setIdUsedByDistributor_1 ((this BasicItem) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_idUsedByDistributor) l_value))))

    
(unless (fboundp 'jm_setProducedBy_1) (cl-defgeneric jm_setProducedBy_1 (this p1)))
(cl-defmethod jm_setProducedBy_1 ((this BasicItem) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_producedBy) l_value))))

    
(unless (fboundp 'jm_setProductionDate_1) (cl-defgeneric jm_setProductionDate_1 (this p1)))
(cl-defmethod jm_setProductionDate_1 ((this BasicItem) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_productionDate) l_value))))

    
(unless (fboundp 'jm_setStartProductionDate_1) (cl-defgeneric jm_setStartProductionDate_1 (this p1)))
(cl-defmethod jm_setStartProductionDate_1 ((this BasicItem) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_startProductionDate) l_value))))

    
(unless (fboundp 'jm_setDescription_1) (cl-defgeneric jm_setDescription_1 (this p1)))
(cl-defmethod jm_setDescription_1 ((this BasicItem) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_description) l_value))))

    
(unless (fboundp 'jm_setKeywords_1) (cl-defgeneric jm_setKeywords_1 (this p1)))
(cl-defmethod jm_setKeywords_1 ((this BasicItem) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_keywords) l_value))))

    
(unless (fboundp 'jm_setCategory_1) (cl-defgeneric jm_setCategory_1 (this p1)))
(cl-defmethod jm_setCategory_1 ((this BasicItem) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_category) l_value))))

    
(unless (fboundp 'jm_setType_1) (cl-defgeneric jm_setType_1 (this p1)))
(cl-defmethod jm_setType_1 ((this BasicItem) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_type) l_value))))

    
(unless (fboundp 'jm_setSmallImage_1) (cl-defgeneric jm_setSmallImage_1 (this p1)))
(cl-defmethod jm_setSmallImage_1 ((this BasicItem) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_smallImage) l_value))))

    
(unless (fboundp 'jm_setMediumImage_1) (cl-defgeneric jm_setMediumImage_1 (this p1)))
(cl-defmethod jm_setMediumImage_1 ((this BasicItem) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_mediumImage) l_value))))

    
(unless (fboundp 'jm_setLargeImage_1) (cl-defgeneric jm_setLargeImage_1 (this p1)))
(cl-defmethod jm_setLargeImage_1 ((this BasicItem) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_largeImage) l_value))))

    
(unless (fboundp 'jm_setTimeEntered_1) (cl-defgeneric jm_setTimeEntered_1 (this p1)))
(cl-defmethod jm_setTimeEntered_1 ((this BasicItem) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_timeEntered) l_value))))

    
(unless (fboundp 'jm_setLastModified_1) (cl-defgeneric jm_setLastModified_1 (this p1)))
(cl-defmethod jm_setLastModified_1 ((this BasicItem) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_lastModified) l_value))))

    
(unless (fboundp 'jm_setPrice_1) (cl-defgeneric jm_setPrice_1 (this p1)))
(cl-defmethod jm_setPrice_1 ((this BasicItem) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_price) l_value))))

    
(unless (fboundp 'jm_setComment_1) (cl-defgeneric jm_setComment_1 (this p1)))
(cl-defmethod jm_setComment_1 ((this BasicItem) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_comment) l_value))))

    
(unless (fboundp 'jm_setCustoms_1) (cl-defgeneric jm_setCustoms_1 (this p1)))
(cl-defmethod jm_setCustoms_1 ((this BasicItem) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_customs) l_value))))

    
(unless (fboundp 'jm_setDownloads_1) (cl-defgeneric jm_setDownloads_1 (this p1)))
(cl-defmethod jm_setDownloads_1 ((this BasicItem) l_value)
  (let (l_downloadInteger)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_downloads) l_value)
        (if (not (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) (JR.lexicalField this 'f_downloads)))
            (progn
            (setf l_downloadInteger (JR.lexicalField this 'f_downloads))
            (if (/= (jm_intValue_0 l_downloadInteger) 0)
                (progn
                (jm_setDownloadable_1 this t))))))))

    
(unless (fboundp 'jm_setGroups_1) (cl-defgeneric jm_setGroups_1 (this p1)))
(cl-defmethod jm_setGroups_1 ((this BasicItem) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_groups) l_value))))

    
(unless (fboundp 'jm_setOptions_1) (cl-defgeneric jm_setOptions_1 (this p1)))
(cl-defmethod jm_setOptions_1 ((this BasicItem) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_options) l_value))))

    
(unless (fboundp 'jm_setPermissions_1) (cl-defgeneric jm_setPermissions_1 (this p1)))
(cl-defmethod jm_setPermissions_1 ((this BasicItem) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_permissions) l_value))))

    
(unless (fboundp 'jm_setSpecials_1) (cl-defgeneric jm_setSpecials_1 (this p1)))
(cl-defmethod jm_setSpecials_1 ((this BasicItem) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_specials) l_value))))

    
(unless (fboundp 'jm_setEnabled_1) (cl-defgeneric jm_setEnabled_1 (this p1)))
(cl-defmethod jm_setEnabled_1 ((this BasicItem) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_enabled) l_value))))

    
(unless (fboundp 'jm_getId_0) (cl-defgeneric jm_getId_0 (this)))
(cl-defmethod jm_getId_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_itemId)))))

    
(unless (fboundp 'jm_getNumber_0) (cl-defgeneric jm_getNumber_0 (this)))
(cl-defmethod jm_getNumber_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_number)))))

    
(unless (fboundp 'jm_getInBaskets_0) (cl-defgeneric jm_getInBaskets_0 (this)))
(cl-defmethod jm_getInBaskets_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_inBaskets)))))

    
(unless (fboundp 'jm_getWeight_0) (cl-defgeneric jm_getWeight_0 (this)))
(cl-defmethod jm_getWeight_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_weight)))))

    
(unless (fboundp 'jm_getNewOrUsed_0) (cl-defgeneric jm_getNewOrUsed_0 (this)))
(cl-defmethod jm_getNewOrUsed_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_newOrUsed)))))

    
(unless (fboundp 'jm_getSummary_0) (cl-defgeneric jm_getSummary_0 (this)))
(cl-defmethod jm_getSummary_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_summary)))))

    
(unless (fboundp 'jm_getDistributor_0) (cl-defgeneric jm_getDistributor_0 (this)))
(cl-defmethod jm_getDistributor_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_distributor)))))

    
(unless (fboundp 'jm_getIdUsedByDistributor_0) (cl-defgeneric jm_getIdUsedByDistributor_0 (this)))
(cl-defmethod jm_getIdUsedByDistributor_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_idUsedByDistributor)))))

    
(unless (fboundp 'jm_getProducedBy_0) (cl-defgeneric jm_getProducedBy_0 (this)))
(cl-defmethod jm_getProducedBy_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_producedBy)))))

    
(unless (fboundp 'jm_getProductionDate_0) (cl-defgeneric jm_getProductionDate_0 (this)))
(cl-defmethod jm_getProductionDate_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_productionDate)))))

    
(unless (fboundp 'jm_getStartProductionDate_0) (cl-defgeneric jm_getStartProductionDate_0 (this)))
(cl-defmethod jm_getStartProductionDate_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_startProductionDate)))))

    
(unless (fboundp 'jm_getDescription_0) (cl-defgeneric jm_getDescription_0 (this)))
(cl-defmethod jm_getDescription_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_description)))))

    
(unless (fboundp 'jm_getKeywords_0) (cl-defgeneric jm_getKeywords_0 (this)))
(cl-defmethod jm_getKeywords_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_keywords)))))

    
(unless (fboundp 'jm_getCategory_0) (cl-defgeneric jm_getCategory_0 (this)))
(cl-defmethod jm_getCategory_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_category)))))

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_type)))))

    
(unless (fboundp 'jm_getSmallImage_0) (cl-defgeneric jm_getSmallImage_0 (this)))
(cl-defmethod jm_getSmallImage_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_smallImage)))))

    
(unless (fboundp 'jm_getMediumImage_0) (cl-defgeneric jm_getMediumImage_0 (this)))
(cl-defmethod jm_getMediumImage_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_mediumImage)))))

    
(unless (fboundp 'jm_getLargeImage_0) (cl-defgeneric jm_getLargeImage_0 (this)))
(cl-defmethod jm_getLargeImage_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_largeImage)))))

    
(unless (fboundp 'jm_getTimeEntered_0) (cl-defgeneric jm_getTimeEntered_0 (this)))
(cl-defmethod jm_getTimeEntered_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_timeEntered)))))

    
(unless (fboundp 'jm_getLastModified_0) (cl-defgeneric jm_getLastModified_0 (this)))
(cl-defmethod jm_getLastModified_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_lastModified)))))

    
(unless (fboundp 'jm_getPrice_0) (cl-defgeneric jm_getPrice_0 (this)))
(cl-defmethod jm_getPrice_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_price)))))

    
(unless (fboundp 'jm_getComment_0) (cl-defgeneric jm_getComment_0 (this)))
(cl-defmethod jm_getComment_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_comment)))))

    
(unless (fboundp 'jm_getCustoms_0) (cl-defgeneric jm_getCustoms_0 (this)))
(cl-defmethod jm_getCustoms_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_customs)))))

    
(unless (fboundp 'jm_getDownloads_0) (cl-defgeneric jm_getDownloads_0 (this)))
(cl-defmethod jm_getDownloads_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_downloads)))))

    
(unless (fboundp 'jm_getGroups_0) (cl-defgeneric jm_getGroups_0 (this)))
(cl-defmethod jm_getGroups_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_groups)))))

    
(unless (fboundp 'jm_getOptions_0) (cl-defgeneric jm_getOptions_0 (this)))
(cl-defmethod jm_getOptions_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_options)))))

    
(unless (fboundp 'jm_getPermissions_0) (cl-defgeneric jm_getPermissions_0 (this)))
(cl-defmethod jm_getPermissions_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_permissions)))))

    
(unless (fboundp 'jm_getSpecials_0) (cl-defgeneric jm_getSpecials_0 (this)))
(cl-defmethod jm_getSpecials_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_specials)))))

    
(unless (fboundp 'jm_setDownloadable_1) (cl-defgeneric jm_setDownloadable_1 (this p1)))
(cl-defmethod jm_setDownloadable_1 ((this BasicItem) l_downloadable)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_downloadable) l_downloadable))))

    
(unless (fboundp 'jm_isDownloadable_0) (cl-defgeneric jm_isDownloadable_0 (this)))
(cl-defmethod jm_isDownloadable_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_downloadable)))))

    
(unless (fboundp 'jm_getEnabled_0) (cl-defgeneric jm_getEnabled_0 (this)))
(cl-defmethod jm_getEnabled_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_enabled)))))

    
(unless (fboundp 'jm_getTotal_0) (cl-defgeneric jm_getTotal_0 (this)))
(cl-defmethod jm_getTotal_0 ((this BasicItem))
  (let (l_itemTotal)
    (cl-block jreturn
        (setf l_itemTotal (Money.jnew_1 (JR.lexicalField this 'f_price)))
        (jm_multiply_1 l_itemTotal (jm_intValue_0 (JR.lexicalField this 'f_number)))
        (cl-return-from jreturn l_itemTotal))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this BasicItem))
  (let (l_hashMap l_calendar l_time)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRODUCTSEARCHLOGGING))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "toHashMap")))
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID) (JR.lexicalField this 'f_itemId))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_NUMBER) (JR.lexicalField this 'f_number))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_INBASKETS) (JR.lexicalField this 'f_inBaskets))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_WEIGHT) (JR.lexicalField this 'f_weight))
        (jm_put_2 l_hashMap (slot-value (EntryData.jm_getInstance_0) 'f_ENABLE) (JR.lexicalField this 'f_enabled))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_NEWORUSED) (JR.lexicalField this 'f_newOrUsed))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_SUMMARY) (JR.lexicalField this 'f_summary))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_DISTRIBUTOR) (JR.lexicalField this 'f_distributor))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_IDUSEDBYDISTRIBUTOR) (JR.lexicalField this 'f_idUsedByDistributor))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_PRODUCEDBY) (JR.lexicalField this 'f_producedBy))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_PRODUCTIONDATE) (JR.lexicalField this 'f_productionDate))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_STARTPRODUCTIONDATE) (JR.lexicalField this 'f_startProductionDate))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_DESCRIPTION) (JR.lexicalField this 'f_description))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_KEYWORDS) (JR.lexicalField this 'f_keywords))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_CATEGORY) (JR.lexicalField this 'f_category))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_TYPE) (JR.lexicalField this 'f_type))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_SMALLIMAGE) (JR.lexicalField this 'f_smallImage))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_MEDIUMIMAGE) (JR.lexicalField this 'f_mediumImage))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_LARGEIMAGE) (JR.lexicalField this 'f_largeImage))
        (setf l_calendar (Calendar.jm_getInstance_0))
        (setf l_time (jm_toString_0 (jm_getTimeInMillis_0 l_calendar)))
        (jm_put_2 l_hashMap (slot-value (EntryData.jm_getInstance_0) 'f_LASTMODIFIED) l_time)
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_PRICE) (jm_toString_0 (JR.lexicalField this 'f_price)))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_COMMENT) (JR.lexicalField this 'f_comment))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_CUSTOMS) (JR.lexicalField this 'f_customs))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_DOWNLOADS) (jm_getDownloads_0 this))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_GROUPS) (JR.lexicalField this 'f_groups))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_OPTIONS) (JR.lexicalField this 'f_options))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_PERMISSIONS) (JR.lexicalField this 'f_permissions))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_SPECIALS) (JR.lexicalField this 'f_specials))
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_toVector_0) (cl-defgeneric jm_toVector_0 (this)))
(cl-defmethod jm_toVector_0 ((this BasicItem))
  (let (l_values l_calendar l_time)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRODUCTSEARCHLOGGING))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "toVector")))
        (setf l_values (BasicArrayListD.jnew_0))
        (jm_add_1 l_values (JR.lexicalField this 'f_itemId))
        (jm_add_1 l_values (JR.lexicalField this 'f_number))
        (jm_add_1 l_values (JR.lexicalField this 'f_inBaskets))
        (jm_add_1 l_values (JR.lexicalField this 'f_weight))
        (jm_add_1 l_values (JR.lexicalField this 'f_enabled))
        (jm_add_1 l_values (JR.lexicalField this 'f_newOrUsed))
        (jm_add_1 l_values (JR.lexicalField this 'f_summary))
        (jm_add_1 l_values (JR.lexicalField this 'f_distributor))
        (jm_add_1 l_values (JR.lexicalField this 'f_idUsedByDistributor))
        (jm_add_1 l_values (JR.lexicalField this 'f_producedBy))
        (jm_add_1 l_values (JR.lexicalField this 'f_productionDate))
        (jm_add_1 l_values (JR.lexicalField this 'f_startProductionDate))
        (jm_add_1 l_values (JR.lexicalField this 'f_description))
        (jm_add_1 l_values (JR.lexicalField this 'f_keywords))
        (jm_add_1 l_values (JR.lexicalField this 'f_category))
        (jm_add_1 l_values (JR.lexicalField this 'f_type))
        (jm_add_1 l_values (jm_getSmallImage_0 this))
        (jm_add_1 l_values (jm_getMediumImage_0 this))
        (jm_add_1 l_values (jm_getLargeImage_0 this))
        (setf l_calendar (Calendar.jm_getInstance_0))
        (setf l_time (jm_toString_0 (jm_getTimeInMillis_0 l_calendar)))
        (jm_add_1 l_values l_time)
        (jm_add_1 l_values l_time)
        (jm_add_1 l_values (jm_toString_0 (JR.lexicalField this 'f_price)))
        (jm_add_1 l_values (JR.lexicalField this 'f_comment))
        (jm_add_1 l_values (JR.lexicalField this 'f_customs))
        (jm_add_1 l_values (jm_getDownloads_0 this))
        (jm_add_1 l_values (JR.lexicalField this 'f_groups))
        (jm_add_1 l_values (JR.lexicalField this 'f_options))
        (jm_add_1 l_values (JR.lexicalField this 'f_permissions))
        (jm_add_1 l_values (JR.lexicalField this 'f_specials))
        (cl-return-from jreturn l_values))))

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this BasicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getId_0 this)))))
(JR.inheritStatics "BasicItem" "ItemInterface")


(JR.classPackage "BasicItem" "org.allbinary.business.user.commerce.inventory.item")

