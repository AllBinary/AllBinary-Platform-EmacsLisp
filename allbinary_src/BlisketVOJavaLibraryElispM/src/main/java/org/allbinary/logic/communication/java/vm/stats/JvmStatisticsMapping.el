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
;;;; package org.allbinary.logic.communication.java.vm.stats

(defclass JvmStatisticsMapping (JvmStatistics)
  ())

(JR.registerInterfaces (quote JvmStatisticsMapping) (quote (TableMappingInterface )))

    
(defun JvmStatisticsMapping.jnew_0 ()
  (let ((this (make-instance 'JvmStatisticsMapping)))
    (JvmStatisticsMapping.jinit_0 this)
    this))

(defun JvmStatisticsMapping.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "JvmStatistics" 0 this) nil)))
  this)

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this JvmStatisticsMapping))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (JvmStatisticsData.jstatic_FREE_MEMORY_BYTES) (jm_getFreeMemoryBytesString_0 this))
        (jm_put_2 l_hashMap (JvmStatisticsData.jstatic_FREE_MEMORY_KILOBYTES) (jm_getFreeMemoryKilobytesString_0 this))
        (jm_put_2 l_hashMap (JvmStatisticsData.jstatic_FREE_MEMORY_MEGABYTES) (jm_getFreeMemoryMegabytesString_0 this))
        (jm_put_2 l_hashMap (JvmStatisticsData.jstatic_MAX_MEMORY_BYTES) (jm_getMaxMemoryBytesString_0 this))
        (jm_put_2 l_hashMap (JvmStatisticsData.jstatic_MAX_MEMORY_KILOBYTES) (jm_getMaxMemoryKilobytesString_0 this))
        (jm_put_2 l_hashMap (JvmStatisticsData.jstatic_MAX_MEMORY_MEGABYTES) (jm_getMaxMemoryMegabytesString_0 this))
        (jm_put_2 l_hashMap (JvmStatisticsData.jstatic_NUMBER_OF_THREADS) (jm_getNumberOfThreadsString_0 this))
        (jm_put_2 l_hashMap (JvmStatisticsData.jstatic_TOTAL_MEMORY_BYTES) (jm_getTotalMemoryBytesString_0 this))
        (jm_put_2 l_hashMap (JvmStatisticsData.jstatic_TOTAL_MEMORY_KILOBYTES) (jm_getTotalMemoryKilobytesString_0 this))
        (jm_put_2 l_hashMap (JvmStatisticsData.jstatic_TOTAL_MEMORY_MEGABYTES) (jm_getTotalMemoryMegabytesString_0 this))
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this JvmStatisticsMapping))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JvmStatisticsData.jstatic_NAME)))))

    
(unless (fboundp 'jm_toVector_0) (cl-defgeneric jm_toVector_0 (this)))
(cl-defmethod jm_toVector_0 ((this JvmStatisticsMapping))
  (let (l_vector)
    (cl-block jreturn
        (setf l_vector (BasicArrayListD.jnew_0))
        (jm_add_1 l_vector (jm_getFreeMemoryBytesString_0 this))
        (jm_add_1 l_vector (jm_getFreeMemoryKilobytesString_0 this))
        (jm_add_1 l_vector (jm_getFreeMemoryMegabytesString_0 this))
        (jm_add_1 l_vector (jm_getMaxMemoryBytesString_0 this))
        (jm_add_1 l_vector (jm_getMaxMemoryKilobytesString_0 this))
        (jm_add_1 l_vector (jm_getMaxMemoryMegabytesString_0 this))
        (jm_add_1 l_vector (jm_getNumberOfThreadsString_0 this))
        (jm_add_1 l_vector (jm_getTotalMemoryBytesString_0 this))
        (jm_add_1 l_vector (jm_getTotalMemoryKilobytesString_0 this))
        (jm_add_1 l_vector (jm_getTotalMemoryMegabytesString_0 this))
        (cl-return-from jreturn l_vector))))
(JR.inheritStatics "JvmStatisticsMapping" "JvmStatistics")
(JR.inheritStatics "JvmStatisticsMapping" "TableMappingInterface")


(JR.classPackage "JvmStatisticsMapping" "org.allbinary.logic.communication.java.vm.stats")

