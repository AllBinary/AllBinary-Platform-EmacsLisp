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
;;;; package org.allbinary.time

(defclass TimeUtil (JObject)
  ())

(defvar TimeUtil.jcell_instance :jnone)
(defun TimeUtil.jstatic_instance ()
  (when (eq TimeUtil.jcell_instance :jnone) (setq TimeUtil.jcell_instance nil) (setq TimeUtil.jcell_instance (TimeUtil.jnew_0)))
  TimeUtil.jcell_instance)
(defun TimeUtil.jset_instance (value) (setq TimeUtil.jcell_instance value))
(gv-define-simple-setter TimeUtil.jstatic_instance TimeUtil.jset_instance)

(defvar TimeUtil.jcell_calendar :jnone)
(defun TimeUtil.jstatic_calendar ()
  (when (eq TimeUtil.jcell_calendar :jnone) (setq TimeUtil.jcell_calendar nil) (setq TimeUtil.jcell_calendar (Calendar.jm_getInstance_0)))
  TimeUtil.jcell_calendar)
(defun TimeUtil.jset_calendar (value) (setq TimeUtil.jcell_calendar value))
(gv-define-simple-setter TimeUtil.jstatic_calendar TimeUtil.jset_calendar)

(defun TimeUtil.jnew_0 ()
  (let ((this (make-instance 'TimeUtil)))
    (TimeUtil.jinit_0 this)
    this))

(defun TimeUtil.jinit_0 (this)
  this)

    
(defun TimeUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TimeUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_setCalendar_5) (cl-defgeneric jm_setCalendar_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_setCalendar_5 ((this TimeUtil) l_calendar l_yearString l_monthString l_dayString l_hourString)
  (let (l_year l_month l_day l_hour)
    (cl-block jreturn
        (setf l_year (jm_intValue_0 l_yearString))
        (setf l_month (jm_intValue_0 l_monthString))
        (setf l_day (jm_intValue_0 l_dayString))
        (setf l_hour (jm_intValue_0 l_hourString))
        (jm_set_5 l_calendar l_year l_month l_day l_hour 0))))

    
(unless (fboundp 'jm_setCalendarWithTime_7) (cl-defgeneric jm_setCalendarWithTime_7 (this p1 p2 p3 p4 p5 p6 p7)))
(cl-defmethod jm_setCalendarWithTime_7 ((this TimeUtil) l_calendar l_yearString l_monthString l_dayString l_hourString l_minuteString l_secondString)
  (let (l_year l_month l_day l_hour l_minute l_second)
    (cl-block jreturn
        (setf l_year (jm_intValue_0 l_yearString))
        (setf l_month (jm_intValue_0 l_monthString))
        (setf l_day (jm_intValue_0 l_dayString))
        (setf l_hour (jm_intValue_0 l_hourString))
        (setf l_minute (jm_intValue_0 l_minuteString))
        (setf l_second (jm_intValue_0 l_secondString))
        (jm_set_6 l_calendar l_year l_month l_day l_hour l_minute l_second))))

    
(unless (fboundp 'jm_setExpirationCalendar_7) (cl-defgeneric jm_setExpirationCalendar_7 (this p1 p2 p3 p4 p5 p6 p7)))
(cl-defmethod jm_setExpirationCalendar_7 ((this TimeUtil) l_calendar l_yearsString l_monthsString l_daysString l_hoursString l_minutesString l_secondsString)
  (let (l_year l_month l_day l_hour l_minute l_second)
    (cl-block jreturn
        (setf l_year (JR.i32 (+ (jm_get_1 l_calendar (Calendar.jstatic_YEAR)) (jm_intValue_0 l_yearsString))))
        (setf l_month (JR.i32 (+ (jm_get_1 l_calendar (Calendar.jstatic_MONTH)) (jm_intValue_0 l_monthsString))))
        (setf l_day (JR.i32 (+ (jm_get_1 l_calendar (Calendar.jstatic_DAY_OF_MONTH)) (jm_intValue_0 l_daysString))))
        (setf l_hour (JR.i32 (+ (jm_get_1 l_calendar (Calendar.jstatic_HOUR)) (jm_intValue_0 l_hoursString))))
        (setf l_minute (JR.i32 (+ (jm_get_1 l_calendar (Calendar.jstatic_MINUTE)) (jm_intValue_0 l_minutesString))))
        (setf l_second (JR.i32 (+ (jm_get_1 l_calendar (Calendar.jstatic_SECOND)) (jm_intValue_0 l_secondsString))))
        (jm_set_6 l_calendar l_year l_month l_day l_hour l_minute l_second))))

    
(unless (fboundp 'jm_getTotalTime_6) (cl-defgeneric jm_getTotalTime_6 (this p1 p2 p3 p4 p5 p6)))
(cl-defmethod jm_getTotalTime_6 ((this TimeUtil) l_yearString l_monthString l_dayString l_hourString l_minuteString l_secondString)
  (let (l_time l_timeDelta)
    (cl-block jreturn
        (setf l_time (jm_getTimeInMillis_0 (TimeUtil.jstatic_calendar)))
        (jm_setExpirationCalendar_7 this (TimeUtil.jstatic_calendar) l_yearString l_monthString l_dayString l_hourString l_minuteString l_secondString)
        (setf l_timeDelta (jm_getTimeInMillis_0 (TimeUtil.jstatic_calendar)))
        (cl-return-from jreturn (JR.i64 (- l_timeDelta l_time))))))


(JR.classPackage "TimeUtil" "org.allbinary.time")

