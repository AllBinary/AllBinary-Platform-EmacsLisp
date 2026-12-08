;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.media

(defclass DisplaysUtil (JObject)
  ())

(defvar DisplaysUtil.jcell_instance :jnone)
(defun DisplaysUtil.jstatic_instance ()
  (when (eq DisplaysUtil.jcell_instance :jnone) (setq DisplaysUtil.jcell_instance nil) (setq DisplaysUtil.jcell_instance (DisplaysUtil.jnew_0)))
  DisplaysUtil.jcell_instance)
(defun DisplaysUtil.jset_instance (value) (setq DisplaysUtil.jcell_instance value))
(gv-define-simple-setter DisplaysUtil.jstatic_instance DisplaysUtil.jset_instance)

(defun DisplaysUtil.jnew_0 ()
  (let ((this (make-instance 'DisplaysUtil)))
    (DisplaysUtil.jinit_0 this)
    this))

(defun DisplaysUtil.jinit_0 (this)
  this)

    
(defun DisplaysUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DisplaysUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getPrimaryScreenSize_0) (cl-defgeneric jm_getPrimaryScreenSize_0 (this)))
(cl-defmethod jm_getPrimaryScreenSize_0 ((this DisplaysUtil))
  (let (l_dimension)
    (cl-block jreturn
        (setf l_dimension (jm_getScreenSize_0 (Toolkit.jm_getDefaultToolkit_0)))
        (cl-return-from jreturn (Rectangle.jnew_3 (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO) (slot-value l_dimension 'f_width) (slot-value l_dimension 'f_height))))))

    
(unless (fboundp 'jm_getScreenSizesAsRectangleArray_0) (cl-defgeneric jm_getScreenSizesAsRectangleArray_0 (this)))
(cl-defmethod jm_getScreenSizesAsRectangleArray_0 ((this DisplaysUtil))
  (let (l_graphicsEnvironment l_graphicsDeviceArray l_graphicsDevice l_displayMode l_rectangle l_size l_rectangleArray l_index)
    (cl-block jreturn
        (setf l_graphicsEnvironment (GraphicsEnvironment.jm_getLocalGraphicsEnvironment_0))
        (setf l_graphicsDeviceArray (jm_getScreenDevices_0 l_graphicsEnvironment))
        (setf l_graphicsDevice nil)
        (setf l_displayMode nil)
        (setf l_rectangle nil)
        (setf l_size (length l_graphicsDeviceArray))
        (setf l_rectangleArray (JR.newArray nil l_size))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_graphicsDevice (aref l_graphicsDeviceArray l_index))
            (setf l_displayMode (jm_getDisplayMode_0 l_graphicsDevice))
            (setf l_rectangle (Rectangle.jnew_3 (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO) (jm_getWidth_0 l_displayMode) (jm_getHeight_0 l_displayMode)))
            (setf (aref l_rectangleArray l_index) l_rectangle))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_rectangleArray))))


(JR.classPackage "DisplaysUtil" "org.allbinary.media")

