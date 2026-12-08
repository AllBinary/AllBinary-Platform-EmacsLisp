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
;;;; package views.admin.orderhistory

(defclass DateRangeOrderHistoryView (HttpStoreComponentView)
  ((f_logUtil :initform nil)
   (f_VIEWALLORDERS :initform nil)
   (f_VIEWORDERSINLASTHOUR :initform nil)
   (f_VIEWORDERSINLASTDAY :initform nil)
   (f_VIEWORDERSINLASTWEEK :initform nil)
   (f_VIEWORDERSINLAST30DAYS :initform nil)
   (f_request :initform nil)
   (f_shipped :initform nil)
   (f_partiallyShipped :initform nil)
   (f_processing :initform nil)
   (f_preprocessing :initform nil)
   (f_cancelled :initform nil)
   (f_dateType :initform nil)
   (f_toDate :initform nil)
   (f_fromDate :initform nil)
   (f_fromYear :initform nil)
   (f_fromMonth :initform nil)
   (f_fromDay :initform nil)
   (f_fromHour :initform nil)
   (f_toYear :initform nil)
   (f_toMonth :initform nil)
   (f_toDay :initform nil)
   (f_toHour :initform nil)
   (f_command :initform nil)
   (f_ON :initform nil)
   (f_MAXLEN :initform 0)))

(JR.registerInterfaces (quote DateRangeOrderHistoryView) (quote (ValidationComponentInterface DomNodeInterface )))

    
(defun DateRangeOrderHistoryView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'DateRangeOrderHistoryView)))
    (DateRangeOrderHistoryView.jinit_1 this l_transformInfoInterface)
    this))

(defun DateRangeOrderHistoryView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HttpStoreComponentView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_VIEWALLORDERS) "View All")
    (setf (slot-value this 'f_VIEWORDERSINLASTHOUR) "Last Hour")
    (setf (slot-value this 'f_VIEWORDERSINLASTDAY) "Last Day")
    (setf (slot-value this 'f_VIEWORDERSINLASTWEEK) "Last Week")
    (setf (slot-value this 'f_VIEWORDERSINLAST30DAYS) "30 Days")
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_ON) "on")
    (setf (slot-value this 'f_MAXLEN) 15) nil)
        (setf (JR.lexicalField this 'f_request) (jm_getRequest_0 (jm_getPageContext_0 this)))
        (jm_getFormData_0 this)))
  this)

    
(unless (fboundp 'jm_getFormData_0) (cl-defgeneric jm_getFormData_0 (this)))
(cl-defmethod jm_getFormData_0 ((this DateRangeOrderHistoryView))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_dateType) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_DATETYPE)))
        (setf (JR.lexicalField this 'f_preprocessing) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_PREPROCESSINGNAME)))
        (setf (JR.lexicalField this 'f_shipped) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_SHIPPEDNAME)))
        (setf (JR.lexicalField this 'f_partiallyShipped) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_PARTIALLYSHIPPEDNAME)))
        (setf (JR.lexicalField this 'f_processing) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_PROCESSINGNAME)))
        (setf (JR.lexicalField this 'f_cancelled) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_CANCELLEDNAME)))
        (setf (JR.lexicalField this 'f_fromYear) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_FROMYEAR)))
        (setf (JR.lexicalField this 'f_fromMonth) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_FROMMONTH)))
        (setf (JR.lexicalField this 'f_fromDay) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_FROMDAY)))
        (setf (JR.lexicalField this 'f_fromHour) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_FROMHOUR)))
        (setf (JR.lexicalField this 'f_toYear) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_TOYEAR)))
        (setf (JR.lexicalField this 'f_toMonth) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_TOMONTH)))
        (setf (JR.lexicalField this 'f_toDay) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_TODAY)))
        (setf (JR.lexicalField this 'f_toHour) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_TOHOUR)))
        (setf (JR.lexicalField this 'f_command) (jm_getParameter_1 (JR.lexicalField this 'f_request) (GLOBALS2.jstatic_ADMINCOMMAND))))))

    
(unless (fboundp 'jm_addDomNodeInterfaces_0) (cl-defgeneric jm_addDomNodeInterfaces_0 (this)))
(cl-defmethod jm_addDomNodeInterfaces_0 ((this DateRangeOrderHistoryView))
  (let ()
    (cl-block jreturn
        (jm_addDomNodeInterface_1 this this))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this DateRangeOrderHistoryView))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_addDomNodeInterfaces_0 this)
            (cl-return-from jreturn (JR.superCall (quote HttpStoreComponentView) (function jm_view_0) this))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "view()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this DateRangeOrderHistoryView) l_document)
  (let (l_stringBuffer l_node l_orderHistoryVector l_size l_orderHistory l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Attempt to View orders in (fromDate=")
                (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_fromDate))
                (jm_append_1 l_stringBuffer ",toDate=")
                (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_toDate))
                (jm_append_1 l_stringBuffer ") and status")
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "view")))
            (setf l_node (jm_createElement_1 l_document (OrderData.jstatic_ORDERS)))
            (if (and (not (null (JR.lexicalField this 'f_preprocessing))) (= (JR.compareTo (JR.lexicalField this 'f_preprocessing) (JR.lexicalField this 'f_ON)) 0))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Adding Preprocessing Orders" this "toXmlNode")))
                (setf l_orderHistoryVector (jm_getOrders_3 (OrderHistoryEntityFactory.jm_getInstance_0) (OrderHistoryData.jstatic_PREPROCESSING) (JR.lexicalField this 'f_fromDate) (JR.lexicalField this 'f_toDate)))
                (setf l_size (jm_size_0 l_orderHistoryVector))
                (progn
                    (setf l_index 0)
                    (cl-block jbreak (while (< l_index l_size)
                        (cl-block jcontinue
                    (setf l_orderHistory (jm_get_1 l_orderHistoryVector l_index))
                    (jm_appendChild_1 l_node (jm_toXmlNode_1 l_orderHistory l_document)))
                        (setf l_index (JR.i32 (+ l_index 1))))))))
            (if (and (not (null (JR.lexicalField this 'f_shipped))) (= (JR.compareTo (JR.lexicalField this 'f_shipped) (JR.lexicalField this 'f_ON)) 0))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Adding Shipped Orders" this "toXmlNode")))
                (setf l_orderHistoryVector (jm_getOrders_3 (OrderHistoryEntityFactory.jm_getInstance_0) (OrderHistoryData.jstatic_SHIPPED) (JR.lexicalField this 'f_fromDate) (JR.lexicalField this 'f_toDate)))
                (setf l_size (jm_size_0 l_orderHistoryVector))
                (progn
                    (setf l_index 0)
                    (cl-block jbreak (while (< l_index l_size)
                        (cl-block jcontinue
                    (setf l_orderHistory (jm_get_1 l_orderHistoryVector l_index))
                    (jm_appendChild_1 l_node (jm_toXmlNode_1 l_orderHistory l_document)))
                        (setf l_index (JR.i32 (+ l_index 1))))))))
            (if (and (not (null (JR.lexicalField this 'f_partiallyShipped))) (= (JR.compareTo (JR.lexicalField this 'f_partiallyShipped) (JR.lexicalField this 'f_ON)) 0))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Adding Partially Shipped Orders" this "toDomNode")))
                (setf l_orderHistoryVector (jm_getOrders_3 (OrderHistoryEntityFactory.jm_getInstance_0) (OrderHistoryData.jstatic_PARTIALLYSHIPPED) (JR.lexicalField this 'f_fromDate) (JR.lexicalField this 'f_toDate)))
                (setf l_size (jm_size_0 l_orderHistoryVector))
                (progn
                    (setf l_index 0)
                    (cl-block jbreak (while (< l_index l_size)
                        (cl-block jcontinue
                    (setf l_orderHistory (jm_get_1 l_orderHistoryVector l_index))
                    (jm_appendChild_1 l_node (jm_toXmlNode_1 l_orderHistory l_document)))
                        (setf l_index (JR.i32 (+ l_index 1))))))))
            (if (and (not (null (JR.lexicalField this 'f_processing))) (= (JR.compareTo (JR.lexicalField this 'f_processing) (JR.lexicalField this 'f_ON)) 0))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Adding Processing Orders" this "toXmlNode")))
                (setf l_orderHistoryVector (jm_getOrders_3 (OrderHistoryEntityFactory.jm_getInstance_0) (OrderHistoryData.jstatic_PROCESSING) (JR.lexicalField this 'f_fromDate) (JR.lexicalField this 'f_toDate)))
                (setf l_size (jm_size_0 l_orderHistoryVector))
                (progn
                    (setf l_index 0)
                    (cl-block jbreak (while (< l_index l_size)
                        (cl-block jcontinue
                    (setf l_orderHistory (jm_get_1 l_orderHistoryVector l_index))
                    (jm_appendChild_1 l_node (jm_toXmlNode_1 l_orderHistory l_document)))
                        (setf l_index (JR.i32 (+ l_index 1))))))))
            (if (and (not (null (JR.lexicalField this 'f_cancelled))) (= (JR.compareTo (JR.lexicalField this 'f_cancelled) (JR.lexicalField this 'f_ON)) 0))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Adding Cancelled Orders" this "view")))
                (setf l_orderHistoryVector (jm_getOrders_3 (OrderHistoryEntityFactory.jm_getInstance_0) (OrderHistoryData.jstatic_CANCELLED) (JR.lexicalField this 'f_fromDate) (JR.lexicalField this 'f_toDate)))
                (setf l_size (jm_size_0 l_orderHistoryVector))
                (progn
                    (setf l_index 0)
                    (cl-block jbreak (while (< l_index l_size)
                        (cl-block jcontinue
                    (setf l_orderHistory (jm_get_1 l_orderHistoryVector l_index))
                    (jm_appendChild_1 l_node (jm_toXmlNode_1 l_orderHistory l_document)))
                        (setf l_index (JR.i32 (+ l_index 1))))))))
            (jm_appendChild_1 l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (OrderHistoryData.jstatic_PREPROCESSINGNAME) (OrderHistoryData.jstatic_PREPROCESSING)))
            (jm_appendChild_1 l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (OrderHistoryData.jstatic_PROCESSINGNAME) (OrderHistoryData.jstatic_PROCESSING)))
            (jm_appendChild_1 l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (OrderHistoryData.jstatic_CANCELLEDNAME) (OrderHistoryData.jstatic_CANCELLED)))
            (jm_appendChild_1 l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (OrderHistoryData.jstatic_PARTIALLYSHIPPEDNAME) (OrderHistoryData.jstatic_PARTIALLYSHIPPED)))
            (jm_appendChild_1 l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (OrderHistoryData.jstatic_SHIPPEDNAME) (OrderHistoryData.jstatic_SHIPPED)))
            (jm_appendChild_1 l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (GLOBALS2.jstatic_VIEWNAME) (GLOBALS2.jstatic_VIEW)))
            (cl-return-from jreturn l_node)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_XSLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "toXmlNode" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this DateRangeOrderHistoryView))
  (let (l_isValid l_calendar l_currentTime l_rangeDate l_thirtyDays l_oneWeek l_oneDay l_oneHour l_rangeDateLong l_time l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_isValid t)
            (if (or (null (JR.lexicalField this 'f_dateType)) (and (/= (JR.compareTo (JR.lexicalField this 'f_dateType) (OrderHistoryData.jstatic_TYPELONG)) 0) (/= (JR.compareTo (JR.lexicalField this 'f_dateType) (OrderHistoryData.jstatic_TYPECAESAR)) 0)))
                (progn
                (setf l_isValid nil)))
            (if (not (null (JR.lexicalField this 'f_dateType)))
                (progn
                (if (= (JR.compareTo (JR.lexicalField this 'f_dateType) (OrderHistoryData.jstatic_TYPELONG)) 0)
                    (progn
                    (setf l_calendar (Calendar.jm_getInstance_0))
                    (setf l_currentTime (jm_getTimeInMillis_0 l_calendar))
                    (setf l_rangeDate (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
                    (if (= (JR.compareTo (JR.lexicalField this 'f_command) (JR.lexicalField this 'f_VIEWORDERSINLASTHOUR)) 0)
                        (progn
                        (setf l_oneHour (JR.i64 (* (JR.i64 (* 60 60)) 1000)))
                        (setf l_rangeDate (jm_toString_0 l_oneHour)))
                        (if (= (JR.compareTo (JR.lexicalField this 'f_command) (JR.lexicalField this 'f_VIEWORDERSINLASTDAY)) 0)
                        (progn
                        (setf l_oneDay (JR.i64 (* (JR.i64 (* (JR.i64 (* 24 60)) 60)) 1000)))
                        (setf l_rangeDate (jm_toString_0 l_oneDay)))
                        (if (= (JR.compareTo (JR.lexicalField this 'f_command) (JR.lexicalField this 'f_VIEWORDERSINLASTWEEK)) 0)
                        (progn
                        (setf l_oneWeek (JR.i64 (* (JR.i64 (* (JR.i64 (* (JR.i64 (* 7 24)) 60)) 60)) 1000)))
                        (setf l_rangeDate (jm_toString_0 l_oneWeek)))
                        (if (= (JR.compareTo (JR.lexicalField this 'f_command) (JR.lexicalField this 'f_VIEWORDERSINLAST30DAYS)) 0)
                        (progn
                        (setf l_thirtyDays (JR.i64 (* (JR.i64 (* (JR.i64 (* (JR.i64 (* 30 24)) 60)) 60)) 1000)))
                        (setf l_rangeDate (jm_toString_0 l_thirtyDays)))
                        (if (= (JR.compareTo (JR.lexicalField this 'f_command) (JR.lexicalField this 'f_VIEWALLORDERS)) 0)
                        (progn
                        (setf l_rangeDate (jm_toString_0 l_currentTime))))))))
                    (setf l_rangeDateLong (jm_longValue_0 l_rangeDate))
                    (setf (JR.lexicalField this 'f_fromDate) (jm_toString_0 (JR.i64 (- l_currentTime l_rangeDateLong))))
                    (setf l_time (JR.newString (jm_toString_0 l_currentTime)))
                    (setf (JR.lexicalField this 'f_toDate) l_time))
                    (if (= (JR.compareTo (JR.lexicalField this 'f_dateType) (OrderHistoryData.jstatic_TYPECAESAR)) 0)
                    (progn
                    (setf l_calendar (Calendar.jm_getInstance_0))
                    (jm_setCalendar_5 (TimeUtil.jm_getInstance_0) l_calendar (JR.lexicalField this 'f_fromYear) (JR.lexicalField this 'f_fromMonth) (JR.lexicalField this 'f_fromDay) (JR.lexicalField this 'f_fromHour))
                    (setf (JR.lexicalField this 'f_fromDate) (jm_toString_0 (jm_getTimeInMillis_0 l_calendar)))
                    (jm_setCalendar_5 (TimeUtil.jm_getInstance_0) l_calendar (JR.lexicalField this 'f_toYear) (JR.lexicalField this 'f_toMonth) (JR.lexicalField this 'f_toDay) (JR.lexicalField this 'f_toHour))
                    (setf (JR.lexicalField this 'f_toDate) (jm_toString_0 (jm_getTimeInMillis_0 l_calendar))))))
                (if (or (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) (JR.lexicalField this 'f_toDate)) (> (length (JR.lexicalField this 'f_toDate)) (JR.lexicalField this 'f_MAXLEN)))
                    (progn
                    (setf l_isValid nil)))
                (if (or (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) (JR.lexicalField this 'f_fromDate)) (> (length (JR.lexicalField this 'f_fromDate)) (JR.lexicalField this 'f_MAXLEN)))
                    (progn
                    (setf l_isValid nil)))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Attempt to View orders in (fromDate=")
                (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_fromDate))
                (jm_append_1 l_stringBuffer ",toDate=")
                (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_toDate))
                (jm_append_1 l_stringBuffer ")")
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
            (cl-return-from jreturn l_isValid)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Exception in validation" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this DateRangeOrderHistoryView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this DateRangeOrderHistoryView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this DateRangeOrderHistoryView))
  (let (l_result)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_result (StringMaker.jnew_0))
            (if (or (null (JR.lexicalField this 'f_dateType)) (and (/= (JR.compareTo (JR.lexicalField this 'f_dateType) (OrderHistoryData.jstatic_TYPELONG)) 0) (/= (JR.compareTo (JR.lexicalField this 'f_dateType) (OrderHistoryData.jstatic_TYPECAESAR)) 0)))
                (progn
                (jm_append_1 l_result "DATETYPE not recognized")))
            (if (or (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) (JR.lexicalField this 'f_toDate)) (> (length (JR.lexicalField this 'f_toDate)) (JR.lexicalField this 'f_MAXLEN)))
                (progn
                (jm_append_1 l_result "Invalid To Date")))
            (if (or (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) (JR.lexicalField this 'f_fromDate)) (> (length (JR.lexicalField this 'f_fromDate)) (JR.lexicalField this 'f_MAXLEN)))
                (progn
                (jm_append_1 l_result "Invalid From Date")))
            (cl-return-from jreturn (jm_toString_0 l_result))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate validation error info" this "validationInfo()" l_e)))
            (cl-return-from jreturn "Error Getting Validation Info"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this DateRangeOrderHistoryView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote HttpStoreComponentView) (function jm_getTransformInfoInterface_0) this)))))
(JR.inheritStatics "DateRangeOrderHistoryView" "HttpStoreComponentView")
(JR.inheritStatics "DateRangeOrderHistoryView" "ValidationComponentInterface")
(JR.inheritStatics "DateRangeOrderHistoryView" "DomNodeInterface")


(JR.classPackage "DateRangeOrderHistoryView" "views.admin.orderhistory")

