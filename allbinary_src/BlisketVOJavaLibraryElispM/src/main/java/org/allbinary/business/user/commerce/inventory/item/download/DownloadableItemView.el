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

(defclass DownloadableItemView (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_downloadableItem :initform nil)))

(JR.registerInterfaces (quote DownloadableItemView) (quote (DomNodeInterface )))

    
(defun DownloadableItemView.jnew_1 (l_downloadableItem)
  (let ((this (make-instance 'DownloadableItemView)))
    (DownloadableItemView.jinit_1 this l_downloadableItem)
    this))

(defun DownloadableItemView.jinit_1 (this l_downloadableItem)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_downloadableItem) l_downloadableItem)))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this DownloadableItemView) l_document)
  (let (l_hashMap l_totalTime l_calendar l_year l_month l_day l_hour l_minute l_second l_yearDelta l_monthDelta l_dayDelta l_hourDelta l_minuteDelta l_secondDelta l_keySet l_node l_stringUtil l_nameArray l_size l_name l_value l_index)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRODUCTSEARCHLOGGING))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "toXmlNode")))
        (setf l_hashMap (jm_toHashMap_0 (JR.lexicalField this 'f_downloadableItem)))
        (setf l_totalTime (jm_longValue_0 (jm_getValidTime_0 (JR.lexicalField this 'f_downloadableItem))))
        (setf l_calendar (Calendar.jm_getInstance_0))
        (setf l_year (jm_get_1 l_calendar (Calendar.jstatic_YEAR)))
        (setf l_month (jm_get_1 l_calendar (Calendar.jstatic_MONTH)))
        (setf l_day (jm_get_1 l_calendar (Calendar.jstatic_DAY_OF_MONTH)))
        (setf l_hour (jm_get_1 l_calendar (Calendar.jstatic_HOUR)))
        (setf l_minute (jm_get_1 l_calendar (Calendar.jstatic_MINUTE)))
        (setf l_second (jm_get_1 l_calendar (Calendar.jstatic_SECOND)))
        (jm_setTimeInMillis_1 l_calendar (JR.i64 (+ (jm_getTimeInMillis_0 l_calendar) l_totalTime)))
        (setf l_yearDelta (jm_get_1 l_calendar (Calendar.jstatic_YEAR)))
        (setf l_monthDelta (jm_get_1 l_calendar (Calendar.jstatic_MONTH)))
        (setf l_dayDelta (jm_get_1 l_calendar (Calendar.jstatic_DAY_OF_MONTH)))
        (setf l_hourDelta (jm_get_1 l_calendar (Calendar.jstatic_HOUR)))
        (setf l_minuteDelta (jm_get_1 l_calendar (Calendar.jstatic_MINUTE)))
        (setf l_secondDelta (jm_get_1 l_calendar (Calendar.jstatic_SECOND)))
        (jm_put_2 l_hashMap (DownloadItemData.jstatic_VALID_TIME_YEARS) (JR.str (JR.i32 (- l_yearDelta l_year))))
        (jm_put_2 l_hashMap (DownloadItemData.jstatic_VALID_TIME_MONTHS) (JR.str (JR.i32 (- l_monthDelta l_month))))
        (jm_put_2 l_hashMap (DownloadItemData.jstatic_VALID_TIME_DAYS) (JR.str (JR.i32 (- l_dayDelta l_day))))
        (jm_put_2 l_hashMap (DownloadItemData.jstatic_VALID_TIME_HOURS) (JR.str (JR.i32 (- l_hourDelta l_hour))))
        (jm_put_2 l_hashMap (DownloadItemData.jstatic_VALID_TIME_MINUTES) (JR.str (JR.i32 (- l_minuteDelta l_minute))))
        (jm_put_2 l_hashMap (DownloadItemData.jstatic_VALID_TIME_SECONDS) (JR.str (JR.i32 (- l_secondDelta l_second))))
        (setf l_keySet (jm_keySet_0 l_hashMap))
        (setf l_node (jm_createElement_1 l_document (DownloadItemData.jstatic_NAME)))
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (setf l_nameArray (jm_toArray_0 l_keySet))
        (setf l_size (length l_nameArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_name (aref l_nameArray l_index))
            (setf l_value (jm_get_1 l_hashMap l_name))
            (setf l_value (jm_getNonNull_1 l_stringUtil l_value))
            (jm_appendChild_1 l_node (ModDomHelper.jm_createNameValueNodes_3 l_document l_name l_value)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_node))))

    
(unless (fboundp 'jm_toXmlDoc_0) (cl-defgeneric jm_toXmlDoc_0 (this)))
(cl-defmethod jm_toXmlDoc_0 ((this DownloadableItemView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this DownloadableItemView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))
(JR.inheritStatics "DownloadableItemView" "DomNodeInterface")


(JR.classPackage "DownloadableItemView" "org.allbinary.business.user.commerce.inventory.item.download")

