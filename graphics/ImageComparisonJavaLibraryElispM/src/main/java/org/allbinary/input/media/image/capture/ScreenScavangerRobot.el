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
;;;; package org.allbinary.input.media.image.capture

(defclass ScreenScavangerRobot (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)))

    
(defun ScreenScavangerRobot.jnew_0 ()
  (let ((this (make-instance 'ScreenScavangerRobot)))
    (ScreenScavangerRobot.jinit_0 this)
    this))

(defun ScreenScavangerRobot.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getScreenAsBufferedImages_0) (cl-defgeneric jm_getScreenAsBufferedImages_0 (this)))
(cl-defmethod jm_getScreenAsBufferedImages_0 ((this ScreenScavangerRobot))
  (let (l_dimScreenSize l_rectScreenSize l_robotHashtable l_bufferedImageArray l_index l_inputRobotInterface)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "getScreenAsBufferedImages")
        (setf l_dimScreenSize (jm_getScreenSize_0 (Toolkit.jm_getDefaultToolkit_0)))
        (setf l_rectScreenSize (Rectangle.jnew_1 l_dimScreenSize))
        (setf l_robotHashtable (jm_get_0 (InputRobotFactory.jm_getInstance_0)))
        (setf l_bufferedImageArray (JR.newArray nil 1))
        (setf l_index 0)
        (setf l_inputRobotInterface (jm_get_1 l_robotHashtable "Java Robot"))
        (setf (aref l_bufferedImageArray l_index) (jm_createScreenCapture_1 l_inputRobotInterface l_rectScreenSize))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Finish" this "getScreenAsBufferedImages")
        (cl-return-from jreturn l_bufferedImageArray))))


(JR.classPackage "ScreenScavangerRobot" "org.allbinary.input.media.image.capture")

