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
;;;; package org.allbinary.android.input.motion.button

(defclass TouchButtonAndroidResources (Init)
  ())

(defun TouchButtonAndroidResources.jnew_0 ()
  (let ((this (make-instance 'TouchButtonAndroidResources)))
    (TouchButtonAndroidResources.jinit_0 this)
    this))

(defun TouchButtonAndroidResources.jinit_0 (this)
  (JR.superInit "Init" 0 this)
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this TouchButtonAndroidResources))
  (let (l_resourceUtil l_androidResources l_RESOURCE_STRING_ARRAY l_RESOURCE_ARRAY l_index)
    (cl-block jreturn
        (setf l_resourceUtil (ResourceUtil.jm_getInstance_0))
        (setf l_androidResources (AndroidResources.jm_getInstance_0))
        (setf l_RESOURCE_STRING_ARRAY (vector (TouchButtonBlankResource.jm_getInstance_0) (TouchButtonGenericActionResource.jm_getInstance_0) (TouchButtonStartResource.jm_getInstance_0) (TouchButtonUpResource.jm_getInstance_0) (TouchButtonDownResource.jm_getInstance_0) (TouchButtonTurnLeftResource.jm_getInstance_0) (TouchButtonTurnRightResource.jm_getInstance_0) (TouchButtonStrafeLeftResource.jm_getInstance_0) (TouchButtonStrafeRightResource.jm_getInstance_0)))
        (setf l_RESOURCE_ARRAY (JR.tagArray "I" (JR.newArray 0 (length l_RESOURCE_STRING_ARRAY))))
        (if (= (slot-value (CommonButtons.jm_getInstance_0) 'f_STANDARD_BUTTON_SIZE) 128)
            (progn
            (setf (aref l_RESOURCE_ARRAY 0) (slot-value (slot-value l_androidResources 'f_raw) 'f_touch_button_128_by_128))
            (setf (aref l_RESOURCE_ARRAY 1) (slot-value (slot-value l_androidResources 'f_raw) 'f_touch_button_generic_action_128_by_128))
            (setf (aref l_RESOURCE_ARRAY 2) (slot-value (slot-value l_androidResources 'f_raw) 'f_touch_button_start_128_by_128))
            (setf (aref l_RESOURCE_ARRAY 3) (slot-value (slot-value l_androidResources 'f_raw) 'f_touch_button_up_arrow_128_by_128))
            (setf (aref l_RESOURCE_ARRAY 4) (slot-value (slot-value l_androidResources 'f_raw) 'f_touch_button_down_arrow_128_by_128))
            (setf (aref l_RESOURCE_ARRAY 5) (slot-value (slot-value l_androidResources 'f_raw) 'f_touch_button_turn_left_arrow_128_by_128))
            (setf (aref l_RESOURCE_ARRAY 6) (slot-value (slot-value l_androidResources 'f_raw) 'f_touch_button_turn_right_arrow_128_by_128))
            (setf (aref l_RESOURCE_ARRAY 7) (slot-value (slot-value l_androidResources 'f_raw) 'f_touch_button_strafe_left_arrow_128_by_128))
            (setf (aref l_RESOURCE_ARRAY 8) (slot-value (slot-value l_androidResources 'f_raw) 'f_touch_button_strafe_right_arrow_128_by_128))
            (if (jm_isOverScan_0 (jm_getOperatingSystemInstance_0 (OperatingSystemFactory.jm_getInstance_0)))
                (progn
                (jm_addResource_2 l_resourceUtil (slot-value (aref l_RESOURCE_STRING_ARRAY 2) 'f_HINT) (JR.str (slot-value (slot-value l_androidResources 'f_raw) 'f_ouya_o))))))
            (progn
            (setf (aref l_RESOURCE_ARRAY 0) (slot-value (slot-value l_androidResources 'f_raw) 'f_touch_button_64_by_64))
            (setf (aref l_RESOURCE_ARRAY 1) (slot-value (slot-value l_androidResources 'f_raw) 'f_touch_button_generic_action_64_by_64))
            (setf (aref l_RESOURCE_ARRAY 2) (slot-value (slot-value l_androidResources 'f_raw) 'f_touch_button_start_64_by_64))
            (setf (aref l_RESOURCE_ARRAY 3) (slot-value (slot-value l_androidResources 'f_raw) 'f_touch_button_up_arrow_64_by_64))
            (setf (aref l_RESOURCE_ARRAY 4) (slot-value (slot-value l_androidResources 'f_raw) 'f_touch_button_down_arrow_64_by_64))
            (setf (aref l_RESOURCE_ARRAY 5) (slot-value (slot-value l_androidResources 'f_raw) 'f_touch_button_turn_left_arrow_64_by_64))
            (setf (aref l_RESOURCE_ARRAY 6) (slot-value (slot-value l_androidResources 'f_raw) 'f_touch_button_turn_right_arrow_64_by_64))
            (setf (aref l_RESOURCE_ARRAY 7) (slot-value (slot-value l_androidResources 'f_raw) 'f_touch_button_strafe_left_arrow_64_by_64))
            (setf (aref l_RESOURCE_ARRAY 8) (slot-value (slot-value l_androidResources 'f_raw) 'f_touch_button_strafe_right_arrow_64_by_64))))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_RESOURCE_ARRAY))
                (cl-block jcontinue
            (jm_addResource_2 l_resourceUtil (slot-value (aref l_RESOURCE_STRING_ARRAY l_index) 'f_RESOURCE) (JR.str (aref l_RESOURCE_ARRAY l_index))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))
(JR.inheritStatics "TouchButtonAndroidResources" "Init")


(JR.classPackage "TouchButtonAndroidResources" "org.allbinary.android.input.motion.button")

