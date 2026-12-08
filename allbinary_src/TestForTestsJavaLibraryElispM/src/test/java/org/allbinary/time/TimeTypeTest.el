;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.time

(defclass TimeTypeTest (JObject)
  ())

(defclass TimeTypeTest_TestableTimeTypeUtil (TimeTypeUtil)
  ((f_hour :initform 0)))

        
(defun TimeTypeTest_TestableTimeTypeUtil.jnew_1 (l_hour)
  (let ((this (make-instance 'TimeTypeTest_TestableTimeTypeUtil)))
    (JR.rememberOuter this)
    (TimeTypeTest_TestableTimeTypeUtil.jinit_1 this l_hour)
    this))

(defun TimeTypeTest_TestableTimeTypeUtil.jinit_1 (this l_hour)
  (JR.superInit "TimeTypeUtil" 0 this)
        
  (let ()
    (cl-block jreturn
            (setf (JR.lexicalField this 'f_hour) l_hour)))
  this)

        
(unless (fboundp 'jm_getHourOfDay_0) (cl-defgeneric jm_getHourOfDay_0 (this)))
(cl-defmethod jm_getHourOfDay_0 ((this TimeTypeTest_TestableTimeTypeUtil))
  (let ()
    (cl-block jreturn
            (cl-return-from jreturn (JR.lexicalField this 'f_hour)))))
(JR.inheritStatics "TimeTypeTest_TestableTimeTypeUtil" "TimeTypeUtil")


(defun TimeTypeTest.jnew_0 ()
  (let ((this (make-instance 'TimeTypeTest)))
    (TimeTypeTest.jinit_0 this)
    this))

(defun TimeTypeTest.jinit_0 (this)
  this)

    
(defun TimeTypeTest.jm_millisForHourLocal_1 (l_hour)
  (let (l_cal)
    (cl-block jreturn
        (setf l_cal (Calendar.jm_getInstance_0))
        (jm_set_2 l_cal (Calendar.jstatic_HOUR_OF_DAY) l_hour)
        (jm_set_2 l_cal (Calendar.jstatic_MINUTE) 0)
        (jm_set_2 l_cal (Calendar.jstatic_SECOND) 0)
        (jm_set_2 l_cal (Calendar.jstatic_MILLISECOND) 0)
        (cl-return-from jreturn (jm_getTimeInMillis_0 l_cal)))))

    
(unless (fboundp 'jm_isNight_returnsTrue_for_hours_less_than_6_0) (cl-defgeneric jm_isNight_returnsTrue_for_hours_less_than_6_0 (this)))
(cl-defmethod jm_isNight_returnsTrue_for_hours_less_than_6_0 ((this TimeTypeTest))
  (let (l_util l_h)
    (cl-block jreturn
        "Otherwise - statement - ForEachStmt")))

    
(unless (fboundp 'jm_isNight_returnsTrue_for_hours_greater_than_18_0) (cl-defgeneric jm_isNight_returnsTrue_for_hours_greater_than_18_0 (this)))
(cl-defmethod jm_isNight_returnsTrue_for_hours_greater_than_18_0 ((this TimeTypeTest))
  (let (l_util l_h)
    (cl-block jreturn
        "Otherwise - statement - ForEachStmt")))

    
(unless (fboundp 'jm_isNight_returnsFalse_for_boundary_hours_6_and_18_0) (cl-defgeneric jm_isNight_returnsFalse_for_boundary_hours_6_and_18_0 (this)))
(cl-defmethod jm_isNight_returnsFalse_for_boundary_hours_6_and_18_0 ((this TimeTypeTest))
  (let (l_util l_h)
    (cl-block jreturn
        "Otherwise - statement - ForEachStmt")))

    
(unless (fboundp 'jm_getNightOrDay_returns_expected_label_0) (cl-defgeneric jm_getNightOrDay_returns_expected_label_0 (this)))
(cl-defmethod jm_getNightOrDay_returns_expected_label_0 ((this TimeTypeTest))
  (let (l_nightUtil l_dayUtil)
    (cl-block jreturn
        (setf l_nightUtil (let ((*JR.enclosingInstance* this)) (TimeTypeTest_TestableTimeTypeUtil.jnew_1 0)))
        (Assertions.jm_assertEquals_2 (slot-value l_nightUtil 'f_NIGHT) (jm_getNightOrDay_0 l_nightUtil))
        (setf l_dayUtil (let ((*JR.enclosingInstance* this)) (TimeTypeTest_TestableTimeTypeUtil.jnew_1 12)))
        (Assertions.jm_assertEquals_2 (slot-value l_dayUtil 'f_DAY) (jm_getNightOrDay_0 l_dayUtil)))))

    
(unless (fboundp 'jm_getHourOfDay_long_converts_epoch_to_local_hour_0) (cl-defgeneric jm_getHourOfDay_long_converts_epoch_to_local_hour_0 (this)))
(cl-defmethod jm_getHourOfDay_long_converts_epoch_to_local_hour_0 ((this TimeTypeTest))
  (let (l_util l_millis l_h)
    (cl-block jreturn
        (setf l_util (TimeTypeUtil.jnew_0))
        "Otherwise - statement - ForEachStmt")))

    
(unless (fboundp 'jm_isNight_long_expected_ranges_0) (cl-defgeneric jm_isNight_long_expected_ranges_0 (this)))
(cl-defmethod jm_isNight_long_expected_ranges_0 ((this TimeTypeTest))
  (let (l_util l_millis l_h)
    (cl-block jreturn
        (setf l_util (TimeTypeUtil.jnew_0))
        "Otherwise - statement - ForEachStmt"
        "Otherwise - statement - ForEachStmt")))

    
(unless (fboundp 'jm_getNightOrDay_long_consistency_0) (cl-defgeneric jm_getNightOrDay_long_consistency_0 (this)))
(cl-defmethod jm_getNightOrDay_long_consistency_0 ((this TimeTypeTest))
  (let (l_util l_nightMillis l_dayMillis)
    (cl-block jreturn
        (setf l_util (TimeTypeUtil.jnew_0))
        (setf l_nightMillis (TimeTypeTest.jm_millisForHourLocal_1 0))
        (setf l_dayMillis (TimeTypeTest.jm_millisForHourLocal_1 12))
        (Assertions.jm_assertEquals_2 (slot-value l_util 'f_NIGHT) (jm_getNightOrDay_1 l_util l_nightMillis))
        (Assertions.jm_assertEquals_2 (slot-value l_util 'f_DAY) (jm_getNightOrDay_1 l_util l_dayMillis)))))

    
(unless (fboundp 'jm_boundaries_day_for_long_based_api_0) (cl-defgeneric jm_boundaries_day_for_long_based_api_0 (this)))
(cl-defmethod jm_boundaries_day_for_long_based_api_0 ((this TimeTypeTest))
  (let (l_util l_millis l_h)
    (cl-block jreturn
        (setf l_util (TimeTypeUtil.jnew_0))
        "Otherwise - statement - ForEachStmt")))

    
(unless (fboundp 'jm_constants_accessible_and_stable_0) (cl-defgeneric jm_constants_accessible_and_stable_0 (this)))
(cl-defmethod jm_constants_accessible_and_stable_0 ((this TimeTypeTest))
  (let (l_util)
    (cl-block jreturn
        (setf l_util (TimeTypeUtil.jnew_0))
        (Assertions.jm_assertEquals_2 "Night" (slot-value l_util 'f_NIGHT))
        (Assertions.jm_assertEquals_2 "Day" (slot-value l_util 'f_DAY)))))

    
(unless (fboundp 'jm_getInstance_returns_same_singleton_0) (cl-defgeneric jm_getInstance_returns_same_singleton_0 (this)))
(cl-defmethod jm_getInstance_returns_same_singleton_0 ((this TimeTypeTest))
  (let (l_a l_b)
    (cl-block jreturn
        (setf l_a (TimeTypeUtil.jm_getInstance_0))
        (setf l_b (TimeTypeUtil.jm_getInstance_0))
        (Assertions.jm_assertSame_2 l_a l_b))))


(JR.classPackage "TimeTypeTest" "org.allbinary.time")

