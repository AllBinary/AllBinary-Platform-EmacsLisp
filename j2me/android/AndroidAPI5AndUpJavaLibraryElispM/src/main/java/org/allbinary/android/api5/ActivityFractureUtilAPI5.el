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
;;;; package org.allbinary.android.api5

(defclass ActivityFractureUtilAPI5 (ActivityFractureUtilAPI1)
  ((f_FEATURE_TOUCHSCREEN_MULTITOUCH :initform nil)
   (f_FEATURE_TOUCHSCREEN :initform nil)
   (f_FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT :initform nil)))

(defvar ActivityFractureUtilAPI5.jcell_instance5 :jnone)
(defun ActivityFractureUtilAPI5.jstatic_instance5 ()
  (when (eq ActivityFractureUtilAPI5.jcell_instance5 :jnone) (setq ActivityFractureUtilAPI5.jcell_instance5 nil) (setq ActivityFractureUtilAPI5.jcell_instance5 (ActivityFractureUtilAPI5.jnew_0)))
  ActivityFractureUtilAPI5.jcell_instance5)
(defun ActivityFractureUtilAPI5.jset_instance5 (value) (setq ActivityFractureUtilAPI5.jcell_instance5 value))
(gv-define-simple-setter ActivityFractureUtilAPI5.jstatic_instance5 ActivityFractureUtilAPI5.jset_instance5)

(defun ActivityFractureUtilAPI5.jnew_0 ()
  (let ((this (make-instance 'ActivityFractureUtilAPI5)))
    (ActivityFractureUtilAPI5.jinit_0 this)
    this))

(defun ActivityFractureUtilAPI5.jinit_0 (this)
  (JR.superInit "ActivityFractureUtilAPI1" 0 this)
    (setf (slot-value this 'f_FEATURE_TOUCHSCREEN_MULTITOUCH) "android.hardware.touchscreen.multitouch")
    (setf (slot-value this 'f_FEATURE_TOUCHSCREEN) "android.hardware.touchscreen")
    (setf (slot-value this 'f_FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT) "android.hardware.touchscreen.multitouch.distinct")
  this)

    
(defun ActivityFractureUtilAPI5.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ActivityFractureUtilAPI5.jstatic_instance5)))))

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this ActivityFractureUtilAPI5) l_activity)
  (let (l_touchScreenFactory l_touchScreenTypeFactory l_commonStrings)
    (cl-block jreturn
        (setf l_touchScreenFactory (TouchScreenFactory.jm_getInstance_0))
        (setf l_touchScreenTypeFactory (TouchScreenTypeFactory.jm_getInstance_0))
        (jm_setTouch_1 l_touchScreenFactory (jm_isTouch_1 this l_activity))
        (jm_setMultiTouch_1 l_touchScreenFactory (jm_isMultiTouch_1 this l_activity))
        (jm_setMultiTouchDistinct_1 l_touchScreenFactory (jm_isMultiTouchDistinct_1 this l_activity))
        (jm_update_1 l_touchScreenTypeFactory l_activity)
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (PreLogUtil.jm_put_3 (jm_toString_0 l_touchScreenFactory) this (slot-value l_commonStrings 'f_PROCESS)))))

    
(unless (fboundp 'jm_isTouch_1) (cl-defgeneric jm_isTouch_1 (this p1)))
(cl-defmethod jm_isTouch_1 ((this ActivityFractureUtilAPI5) l_activity)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isFeature_2 this l_activity (JR.lexicalField this 'f_FEATURE_TOUCHSCREEN))))))

    
(unless (fboundp 'jm_isMultiTouch_1) (cl-defgeneric jm_isMultiTouch_1 (this p1)))
(cl-defmethod jm_isMultiTouch_1 ((this ActivityFractureUtilAPI5) l_activity)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isFeature_2 this l_activity (JR.lexicalField this 'f_FEATURE_TOUCHSCREEN_MULTITOUCH))))))

    
(unless (fboundp 'jm_isMultiTouchDistinct_1) (cl-defgeneric jm_isMultiTouchDistinct_1 (this p1)))
(cl-defmethod jm_isMultiTouchDistinct_1 ((this ActivityFractureUtilAPI5) l_activity)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isFeature_2 this l_activity (JR.lexicalField this 'f_FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT))))))

    
(unless (fboundp 'jm_isFeature_2) (cl-defgeneric jm_isFeature_2 (this p1 p2)))
(cl-defmethod jm_isFeature_2 ((this ActivityFractureUtilAPI5) l_activity l_property)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_hasSystemFeature_1 (jm_getPackageManager_0 l_activity) l_property)))))
(JR.inheritStatics "ActivityFractureUtilAPI5" "ActivityFractureUtilAPI1")


(JR.classPackage "ActivityFractureUtilAPI5" "org.allbinary.android.api5")

