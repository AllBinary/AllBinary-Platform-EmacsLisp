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
;;;; package org.allbinary.media.image

(defclass ImageCompleteUtil (JObject)
  ((f_ISREADY :initform nil)
   (f_COMPLETE :initform nil)))

(defvar ImageCompleteUtil.jcell_instance :jnone)
(defun ImageCompleteUtil.jstatic_instance ()
  (when (eq ImageCompleteUtil.jcell_instance :jnone) (setq ImageCompleteUtil.jcell_instance nil) (setq ImageCompleteUtil.jcell_instance (ImageCompleteUtil.jnew_0)))
  ImageCompleteUtil.jcell_instance)
(defun ImageCompleteUtil.jset_instance (value) (setq ImageCompleteUtil.jcell_instance value))
(gv-define-simple-setter ImageCompleteUtil.jstatic_instance ImageCompleteUtil.jset_instance)

(defun ImageCompleteUtil.jnew_0 ()
  (let ((this (make-instance 'ImageCompleteUtil)))
    (ImageCompleteUtil.jinit_0 this)
    this))

(defun ImageCompleteUtil.jinit_0 (this)
    (setf (slot-value this 'f_ISREADY) "isReady")
    (setf (slot-value this 'f_COMPLETE) "Image loading complete for: ")
  this)

    
(defun ImageCompleteUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageCompleteUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_waitForImage_2) (cl-defgeneric jm_waitForImage_2 (this p1 p2)))
(cl-defmethod jm_waitForImage_2 ((this ImageCompleteUtil) l_image l_name)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isReady_3) (cl-defgeneric jm_isReady_3 (this p1 p2 p3)))
(cl-defmethod jm_isReady_3 ((this ImageCompleteUtil) l_image l_name l_timeDelayHelper)
  (let (l_playnImage l_playnCoreImage l_commonStrings)
    (cl-block jreturn
        (setf l_playnImage l_image)
        (setf l_playnCoreImage (jm_getImage_0 l_playnImage))
        (if (or (not (jm_isReady_0 l_playnCoreImage)) (<= (JR.i32 (+ (jm_width_0 l_playnCoreImage) (jm_height_0 l_playnCoreImage))) 0))
            (progn
            (jm_handleTimeout_1 this l_name)
            (cl-return-from jreturn nil)))
        (if (not (jm_isReady_0 l_image))
            (progn
            (jm_init_1 l_image (jm_getImage_0 l_image))
            (if (not (jm_isReady_0 l_image))
                (progn
                (PreLogUtil.jm_put_3 (JR.concat "Waiting for Not Ready Image: " (jm_getName_0 l_image)) this (JR.lexicalField this 'f_ISREADY))))))
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (PreLogUtil.jm_put_3 (JR.concat (JR.lexicalField this 'f_COMPLETE) (jm_getName_0 l_image)) this (slot-value l_commonStrings 'f_SUCCESS))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_handleTimeout_1) (cl-defgeneric jm_handleTimeout_1 (this p1)))
(cl-defmethod jm_handleTimeout_1 ((this ImageCompleteUtil) l_name)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_waitForAll_0) (cl-defgeneric jm_waitForAll_0 (this)))
(cl-defmethod jm_waitForAll_0 ((this ImageCompleteUtil))
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "ImageCompleteUtil" "org.allbinary.media.image")

