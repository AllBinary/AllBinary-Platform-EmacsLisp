;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.time

(defclass TimeTypeUtil (JObject)
  ((f_NIGHT :initform nil)
   (f_DAY :initform nil)))

(defvar TimeTypeUtil.jcell_instance :jnone)
(defun TimeTypeUtil.jstatic_instance ()
  (when (eq TimeTypeUtil.jcell_instance :jnone) (setq TimeTypeUtil.jcell_instance nil) (setq TimeTypeUtil.jcell_instance (TimeTypeUtil.jnew_0)))
  TimeTypeUtil.jcell_instance)
(defun TimeTypeUtil.jset_instance (value) (setq TimeTypeUtil.jcell_instance value))
(gv-define-simple-setter TimeTypeUtil.jstatic_instance TimeTypeUtil.jset_instance)

(defun TimeTypeUtil.jnew_0 ()
  (let ((this (make-instance 'TimeTypeUtil)))
    (TimeTypeUtil.jinit_0 this)
    this))

(defun TimeTypeUtil.jinit_0 (this)
    (setf (slot-value this 'f_NIGHT) "Night")
    (setf (slot-value this 'f_DAY) "Day")
  this)

    
(defun TimeTypeUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TimeTypeUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_isNight_0) (cl-defgeneric jm_isNight_0 (this)))
(cl-defmethod jm_isNight_0 ((this TimeTypeUtil))
  (let (l_hoursOfDay)
    (cl-block jreturn
        (setf l_hoursOfDay (jm_getHourOfDay_0 this))
        (cl-return-from jreturn (or (< l_hoursOfDay 6) (> l_hoursOfDay 18))))))

    
(unless (fboundp 'jm_getHourOfDay_0) (cl-defgeneric jm_getHourOfDay_0 (this)))
(cl-defmethod jm_getHourOfDay_0 ((this TimeTypeUtil))
  (let (l_calendar)
    (cl-block jreturn
        (setf l_calendar (Calendar.jm_getInstance_0))
        (cl-return-from jreturn (jm_get_1 l_calendar (Calendar.jstatic_HOUR_OF_DAY))))))

    
(unless (fboundp 'jm_getNightOrDay_0) (cl-defgeneric jm_getNightOrDay_0 (this)))
(cl-defmethod jm_getNightOrDay_0 ((this TimeTypeUtil))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (if (jm_isNight_0 this) (JR.lexicalField this 'f_NIGHT) (JR.lexicalField this 'f_DAY))))))

    
(unless (fboundp 'jm_getHourOfDay_1) (cl-defgeneric jm_getHourOfDay_1 (this p1)))
(cl-defmethod jm_getHourOfDay_1 ((this TimeTypeUtil) l_timeInMillis)
  (let (l_calendar)
    (cl-block jreturn
        (setf l_calendar (Calendar.jm_getInstance_0))
        (jm_setTimeInMillis_1 l_calendar l_timeInMillis)
        (cl-return-from jreturn (jm_get_1 l_calendar (Calendar.jstatic_HOUR_OF_DAY))))))

    
(unless (fboundp 'jm_isNight_1) (cl-defgeneric jm_isNight_1 (this p1)))
(cl-defmethod jm_isNight_1 ((this TimeTypeUtil) l_timeInMillis)
  (let (l_hoursOfDay)
    (cl-block jreturn
        (setf l_hoursOfDay (jm_getHourOfDay_1 this l_timeInMillis))
        (cl-return-from jreturn (or (< l_hoursOfDay 6) (> l_hoursOfDay 18))))))

    
(unless (fboundp 'jm_getNightOrDay_1) (cl-defgeneric jm_getNightOrDay_1 (this p1)))
(cl-defmethod jm_getNightOrDay_1 ((this TimeTypeUtil) l_timeInMillis)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (if (jm_isNight_1 this l_timeInMillis) (JR.lexicalField this 'f_NIGHT) (JR.lexicalField this 'f_DAY))))))


(JR.classPackage "TimeTypeUtil" "org.allbinary.time")

