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
  ((f_timeDelayHelper :initform nil)
   (f_allTimeDelayHelper :initform nil)))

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
    (setf (slot-value this 'f_timeDelayHelper) (TimeDelayHelper.jnew_1 18000))
    (setf (slot-value this 'f_allTimeDelayHelper) (TimeDelayHelper.jnew_1 120000))
  this)

    
(defun ImageCompleteUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageCompleteUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_waitForImage_2) (cl-defgeneric jm_waitForImage_2 (this p1 p2)))
(cl-defmethod jm_waitForImage_2 ((this ImageCompleteUtil) l_image l_name)
  (let ()
    (cl-block jreturn
        (jm_setStartTime_0 (JR.lexicalField this 'f_timeDelayHelper))
        (jm_waitForATime_3 this l_image l_name (JR.lexicalField this 'f_timeDelayHelper)))))

    
(unless (fboundp 'jm_isReady_3) (cl-defgeneric jm_isReady_3 (this p1 p2 p3)))
(cl-defmethod jm_isReady_3 ((this ImageCompleteUtil) l_image l_name l_timeDelayHelper)
  (let (l_playnImage)
    (cl-block jreturn
        (setf l_playnImage l_image)
        (if (and (not (jm_isReady_0 (jm_getImage_0 l_playnImage))) (eq (JR.i32 (+ (jm_width_0 (jm_getImage_0 l_playnImage)) (jm_height_0 (jm_getImage_0 l_playnImage)))) 0))
            (progn
            (if (jm_isTime_0 l_timeDelayHelper)
                (progn
                (JR.throw (JR.newException "Exception" (JR.concat "isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " l_name)))))
            (cl-return-from jreturn nil)))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_waitForATime_3) (cl-defgeneric jm_waitForATime_3 (this p1 p2 p3)))
(cl-defmethod jm_waitForATime_3 ((this ImageCompleteUtil) l_image l_name l_timeDelayHelper)
  (let (l_playnImage)
    (cl-block jreturn
        (setf l_playnImage l_image)
        (cl-block jbreak (while (and (not (jm_isReady_0 (jm_getImage_0 l_playnImage))) (eq (JR.i32 (+ (jm_width_0 (jm_getImage_0 l_playnImage)) (jm_height_0 (jm_getImage_0 l_playnImage)))) 0))
                (cl-block jcontinue
            (if (jm_isTime_0 l_timeDelayHelper)
                (progn
                (JR.throw (JR.newException "Exception" (JR.concat "waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " l_name)))))))))))

    
(unless (fboundp 'jm_waitForAll_0) (cl-defgeneric jm_waitForAll_0 (this)))
(cl-defmethod jm_waitForAll_0 ((this ImageCompleteUtil))
  (let (l_hashtable l_objectArray l_size l_index)
    (cl-block jreturn
        (jm_setStartTime_0 (JR.lexicalField this 'f_allTimeDelayHelper))
        (setf l_hashtable (jm_getHashtable_0 (GameFeatureImageCacheFactory.jm_getInstance_0)))
        (setf l_objectArray (jm_getKeysAsArray_1 (HashtableUtil.jm_getInstance_0) l_hashtable))
        (setf l_size (length l_objectArray))
        (PreLogUtil.jm_put_3 (JR.concat "Total: " (JR.str l_size)) this "waitForAll")
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (jm_waitForATime_3 this (jm_get_1 l_hashtable (aref l_objectArray l_index)) (aref l_objectArray l_index) (JR.lexicalField this 'f_allTimeDelayHelper)))
                (setf l_index (JR.i32 (+ l_index 1)))))))))


(JR.classPackage "ImageCompleteUtil" "org.allbinary.media.image")

