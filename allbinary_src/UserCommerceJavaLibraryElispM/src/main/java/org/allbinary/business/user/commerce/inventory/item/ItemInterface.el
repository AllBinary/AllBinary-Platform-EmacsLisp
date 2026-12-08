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

(defclass ItemInterface (JObject)
  ())

(JR.registerInterfaces (quote ItemInterface) (quote (TableMappingInterface )))

(defun ItemInterface.jnew_0 ()
  (let ((this (make-instance 'ItemInterface)))
    (ItemInterface.jinit_0 this)
    this))

(defun ItemInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setId_1) (cl-defgeneric jm_setId_1 (this p1)))
(cl-defmethod jm_setId_1 ((this ItemInterface) l_itemId)
  (JR.throw (JR.newException "AbstractMethodError" "setId")))

    
(unless (fboundp 'jm_setNumber_1) (cl-defgeneric jm_setNumber_1 (this p1)))
(cl-defmethod jm_setNumber_1 ((this ItemInterface) l_number)
  (JR.throw (JR.newException "AbstractMethodError" "setNumber")))

    
(unless (fboundp 'jm_setInBaskets_1) (cl-defgeneric jm_setInBaskets_1 (this p1)))
(cl-defmethod jm_setInBaskets_1 ((this ItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setInBaskets")))

    
(unless (fboundp 'jm_setWeight_1) (cl-defgeneric jm_setWeight_1 (this p1)))
(cl-defmethod jm_setWeight_1 ((this ItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setWeight")))

    
(unless (fboundp 'jm_setEnabled_1) (cl-defgeneric jm_setEnabled_1 (this p1)))
(cl-defmethod jm_setEnabled_1 ((this ItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setEnabled")))

    
(unless (fboundp 'jm_setNewOrUsed_1) (cl-defgeneric jm_setNewOrUsed_1 (this p1)))
(cl-defmethod jm_setNewOrUsed_1 ((this ItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setNewOrUsed")))

    
(unless (fboundp 'jm_setSummary_1) (cl-defgeneric jm_setSummary_1 (this p1)))
(cl-defmethod jm_setSummary_1 ((this ItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setSummary")))

    
(unless (fboundp 'jm_setDistributor_1) (cl-defgeneric jm_setDistributor_1 (this p1)))
(cl-defmethod jm_setDistributor_1 ((this ItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setDistributor")))

    
(unless (fboundp 'jm_setIdUsedByDistributor_1) (cl-defgeneric jm_setIdUsedByDistributor_1 (this p1)))
(cl-defmethod jm_setIdUsedByDistributor_1 ((this ItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setIdUsedByDistributor")))

    
(unless (fboundp 'jm_setProducedBy_1) (cl-defgeneric jm_setProducedBy_1 (this p1)))
(cl-defmethod jm_setProducedBy_1 ((this ItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setProducedBy")))

    
(unless (fboundp 'jm_setProductionDate_1) (cl-defgeneric jm_setProductionDate_1 (this p1)))
(cl-defmethod jm_setProductionDate_1 ((this ItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setProductionDate")))

    
(unless (fboundp 'jm_setStartProductionDate_1) (cl-defgeneric jm_setStartProductionDate_1 (this p1)))
(cl-defmethod jm_setStartProductionDate_1 ((this ItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setStartProductionDate")))

    
(unless (fboundp 'jm_setDescription_1) (cl-defgeneric jm_setDescription_1 (this p1)))
(cl-defmethod jm_setDescription_1 ((this ItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setDescription")))

    
(unless (fboundp 'jm_setKeywords_1) (cl-defgeneric jm_setKeywords_1 (this p1)))
(cl-defmethod jm_setKeywords_1 ((this ItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setKeywords")))

    
(unless (fboundp 'jm_setCategory_1) (cl-defgeneric jm_setCategory_1 (this p1)))
(cl-defmethod jm_setCategory_1 ((this ItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setCategory")))

    
(unless (fboundp 'jm_setType_1) (cl-defgeneric jm_setType_1 (this p1)))
(cl-defmethod jm_setType_1 ((this ItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setType")))

    
(unless (fboundp 'jm_setSmallImage_1) (cl-defgeneric jm_setSmallImage_1 (this p1)))
(cl-defmethod jm_setSmallImage_1 ((this ItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setSmallImage")))

    
(unless (fboundp 'jm_setMediumImage_1) (cl-defgeneric jm_setMediumImage_1 (this p1)))
(cl-defmethod jm_setMediumImage_1 ((this ItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setMediumImage")))

    
(unless (fboundp 'jm_setLargeImage_1) (cl-defgeneric jm_setLargeImage_1 (this p1)))
(cl-defmethod jm_setLargeImage_1 ((this ItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setLargeImage")))

    
(unless (fboundp 'jm_setTimeEntered_1) (cl-defgeneric jm_setTimeEntered_1 (this p1)))
(cl-defmethod jm_setTimeEntered_1 ((this ItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setTimeEntered")))

    
(unless (fboundp 'jm_setLastModified_1) (cl-defgeneric jm_setLastModified_1 (this p1)))
(cl-defmethod jm_setLastModified_1 ((this ItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setLastModified")))

    
(unless (fboundp 'jm_setPrice_1) (cl-defgeneric jm_setPrice_1 (this p1)))
(cl-defmethod jm_setPrice_1 ((this ItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setPrice")))

    
(unless (fboundp 'jm_setComment_1) (cl-defgeneric jm_setComment_1 (this p1)))
(cl-defmethod jm_setComment_1 ((this ItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setComment")))

    
(unless (fboundp 'jm_setCustoms_1) (cl-defgeneric jm_setCustoms_1 (this p1)))
(cl-defmethod jm_setCustoms_1 ((this ItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setCustoms")))

    
(unless (fboundp 'jm_setDownloads_1) (cl-defgeneric jm_setDownloads_1 (this p1)))
(cl-defmethod jm_setDownloads_1 ((this ItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setDownloads")))

    
(unless (fboundp 'jm_setGroups_1) (cl-defgeneric jm_setGroups_1 (this p1)))
(cl-defmethod jm_setGroups_1 ((this ItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setGroups")))

    
(unless (fboundp 'jm_setOptions_1) (cl-defgeneric jm_setOptions_1 (this p1)))
(cl-defmethod jm_setOptions_1 ((this ItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setOptions")))

    
(unless (fboundp 'jm_setPermissions_1) (cl-defgeneric jm_setPermissions_1 (this p1)))
(cl-defmethod jm_setPermissions_1 ((this ItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setPermissions")))

    
(unless (fboundp 'jm_setSpecials_1) (cl-defgeneric jm_setSpecials_1 (this p1)))
(cl-defmethod jm_setSpecials_1 ((this ItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setSpecials")))

    
(unless (fboundp 'jm_getId_0) (cl-defgeneric jm_getId_0 (this)))
(cl-defmethod jm_getId_0 ((this ItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getId")))

    
(unless (fboundp 'jm_getNumber_0) (cl-defgeneric jm_getNumber_0 (this)))
(cl-defmethod jm_getNumber_0 ((this ItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getNumber")))

    
(unless (fboundp 'jm_getInBaskets_0) (cl-defgeneric jm_getInBaskets_0 (this)))
(cl-defmethod jm_getInBaskets_0 ((this ItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getInBaskets")))

    
(unless (fboundp 'jm_getWeight_0) (cl-defgeneric jm_getWeight_0 (this)))
(cl-defmethod jm_getWeight_0 ((this ItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getWeight")))

    
(unless (fboundp 'jm_getEnabled_0) (cl-defgeneric jm_getEnabled_0 (this)))
(cl-defmethod jm_getEnabled_0 ((this ItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getEnabled")))

    
(unless (fboundp 'jm_getNewOrUsed_0) (cl-defgeneric jm_getNewOrUsed_0 (this)))
(cl-defmethod jm_getNewOrUsed_0 ((this ItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getNewOrUsed")))

    
(unless (fboundp 'jm_getSummary_0) (cl-defgeneric jm_getSummary_0 (this)))
(cl-defmethod jm_getSummary_0 ((this ItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSummary")))

    
(unless (fboundp 'jm_getDistributor_0) (cl-defgeneric jm_getDistributor_0 (this)))
(cl-defmethod jm_getDistributor_0 ((this ItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getDistributor")))

    
(unless (fboundp 'jm_getIdUsedByDistributor_0) (cl-defgeneric jm_getIdUsedByDistributor_0 (this)))
(cl-defmethod jm_getIdUsedByDistributor_0 ((this ItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getIdUsedByDistributor")))

    
(unless (fboundp 'jm_getProducedBy_0) (cl-defgeneric jm_getProducedBy_0 (this)))
(cl-defmethod jm_getProducedBy_0 ((this ItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getProducedBy")))

    
(unless (fboundp 'jm_getProductionDate_0) (cl-defgeneric jm_getProductionDate_0 (this)))
(cl-defmethod jm_getProductionDate_0 ((this ItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getProductionDate")))

    
(unless (fboundp 'jm_getStartProductionDate_0) (cl-defgeneric jm_getStartProductionDate_0 (this)))
(cl-defmethod jm_getStartProductionDate_0 ((this ItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getStartProductionDate")))

    
(unless (fboundp 'jm_getDescription_0) (cl-defgeneric jm_getDescription_0 (this)))
(cl-defmethod jm_getDescription_0 ((this ItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getDescription")))

    
(unless (fboundp 'jm_getKeywords_0) (cl-defgeneric jm_getKeywords_0 (this)))
(cl-defmethod jm_getKeywords_0 ((this ItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getKeywords")))

    
(unless (fboundp 'jm_getCategory_0) (cl-defgeneric jm_getCategory_0 (this)))
(cl-defmethod jm_getCategory_0 ((this ItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getCategory")))

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this ItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getType")))

    
(unless (fboundp 'jm_getSmallImage_0) (cl-defgeneric jm_getSmallImage_0 (this)))
(cl-defmethod jm_getSmallImage_0 ((this ItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSmallImage")))

    
(unless (fboundp 'jm_getMediumImage_0) (cl-defgeneric jm_getMediumImage_0 (this)))
(cl-defmethod jm_getMediumImage_0 ((this ItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMediumImage")))

    
(unless (fboundp 'jm_getLargeImage_0) (cl-defgeneric jm_getLargeImage_0 (this)))
(cl-defmethod jm_getLargeImage_0 ((this ItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getLargeImage")))

    
(unless (fboundp 'jm_getTimeEntered_0) (cl-defgeneric jm_getTimeEntered_0 (this)))
(cl-defmethod jm_getTimeEntered_0 ((this ItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTimeEntered")))

    
(unless (fboundp 'jm_getLastModified_0) (cl-defgeneric jm_getLastModified_0 (this)))
(cl-defmethod jm_getLastModified_0 ((this ItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getLastModified")))

    
(unless (fboundp 'jm_getPrice_0) (cl-defgeneric jm_getPrice_0 (this)))
(cl-defmethod jm_getPrice_0 ((this ItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPrice")))

    
(unless (fboundp 'jm_getComment_0) (cl-defgeneric jm_getComment_0 (this)))
(cl-defmethod jm_getComment_0 ((this ItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getComment")))

    
(unless (fboundp 'jm_getCustoms_0) (cl-defgeneric jm_getCustoms_0 (this)))
(cl-defmethod jm_getCustoms_0 ((this ItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getCustoms")))

    
(unless (fboundp 'jm_getDownloads_0) (cl-defgeneric jm_getDownloads_0 (this)))
(cl-defmethod jm_getDownloads_0 ((this ItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getDownloads")))

    
(unless (fboundp 'jm_getGroups_0) (cl-defgeneric jm_getGroups_0 (this)))
(cl-defmethod jm_getGroups_0 ((this ItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getGroups")))

    
(unless (fboundp 'jm_getOptions_0) (cl-defgeneric jm_getOptions_0 (this)))
(cl-defmethod jm_getOptions_0 ((this ItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getOptions")))

    
(unless (fboundp 'jm_getPermissions_0) (cl-defgeneric jm_getPermissions_0 (this)))
(cl-defmethod jm_getPermissions_0 ((this ItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPermissions")))

    
(unless (fboundp 'jm_getSpecials_0) (cl-defgeneric jm_getSpecials_0 (this)))
(cl-defmethod jm_getSpecials_0 ((this ItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSpecials")))

    
(unless (fboundp 'jm_getTotal_0) (cl-defgeneric jm_getTotal_0 (this)))
(cl-defmethod jm_getTotal_0 ((this ItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTotal")))
(JR.inheritStatics "ItemInterface" "TableMappingInterface")


(JR.classPackage "ItemInterface" "org.allbinary.business.user.commerce.inventory.item")

