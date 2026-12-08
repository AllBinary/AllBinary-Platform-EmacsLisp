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
;;;; package org.allbinary.graphics.canvas.transition.progress

(defclass AndroidBasicTitleProgressBar (ProgressCanvas)
  ((f_showTitleProgressBarRunnable :initform nil)
   (f_dismissTitleProgressBarRunnable :initform nil)
   (f_titleProgressDialogPortionSetProgressRunnable :initform nil)
   (f_titleProgressDialogSetProgressRunnable :initform nil)
   (f_midletActivity :initform nil)
   (f_portion :initform 0)
   (f_IMAGE :initform nil)
   (f_image :initform nil)
   (f_animation :initform nil)))

(JR.registerInterfaces (quote AndroidBasicTitleProgressBar) (quote (DisplayChangeEventListener )))

(defvar AndroidBasicTitleProgressBar.jcell_RESOURCE :jnone)
(defun AndroidBasicTitleProgressBar.jstatic_RESOURCE ()
  (when (eq AndroidBasicTitleProgressBar.jcell_RESOURCE :jnone) (setq AndroidBasicTitleProgressBar.jcell_RESOURCE nil) (setq AndroidBasicTitleProgressBar.jcell_RESOURCE "ProgressImage"))
  AndroidBasicTitleProgressBar.jcell_RESOURCE)
(defun AndroidBasicTitleProgressBar.jset_RESOURCE (value) (setq AndroidBasicTitleProgressBar.jcell_RESOURCE value))
(gv-define-simple-setter AndroidBasicTitleProgressBar.jstatic_RESOURCE AndroidBasicTitleProgressBar.jset_RESOURCE)

(defvar AndroidBasicTitleProgressBar.jcell_background :jnone)
(defun AndroidBasicTitleProgressBar.jstatic_background ()
  (when (eq AndroidBasicTitleProgressBar.jcell_background :jnone) (setq AndroidBasicTitleProgressBar.jcell_background 0) (setq AndroidBasicTitleProgressBar.jcell_background 0))
  AndroidBasicTitleProgressBar.jcell_background)
(defun AndroidBasicTitleProgressBar.jset_background (value) (setq AndroidBasicTitleProgressBar.jcell_background value))
(gv-define-simple-setter AndroidBasicTitleProgressBar.jstatic_background AndroidBasicTitleProgressBar.jset_background)

    
(defun AndroidBasicTitleProgressBar.jnew_3 (l_title l_backgroundBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'AndroidBasicTitleProgressBar)))
    (AndroidBasicTitleProgressBar.jinit_3 this l_title l_backgroundBasicColor l_foregroundBasicColor)
    this))

(defun AndroidBasicTitleProgressBar.jinit_3 (this l_title l_backgroundBasicColor l_foregroundBasicColor)
  (let (l_size l_index)
    (cl-block jreturn
        (progn (JR.superInit "ProgressCanvas" 3 this l_title l_backgroundBasicColor l_foregroundBasicColor)
    (setf (slot-value this 'f_showTitleProgressBarRunnable) (NullRunnable.jm_getInstance_0))
    (setf (slot-value this 'f_dismissTitleProgressBarRunnable) (NullRunnable.jm_getInstance_0))
    (setf (slot-value this 'f_titleProgressDialogPortionSetProgressRunnable) (NullRunnable.jm_getInstance_0))
    (setf (slot-value this 'f_titleProgressDialogSetProgressRunnable) (NullRunnable.jm_getInstance_0))
    (setf (slot-value this 'f_midletActivity) (AndroidUtil.jstatic_NULL_ACTIVITY))
    (setf (slot-value this 'f_portion) 0)
    (setf (slot-value this 'f_IMAGE) (JR.newArray nil 4))
    (setf (slot-value this 'f_image) (NullImage.jstatic_NULL_IMAGE))
    (setf (slot-value this 'f_animation) (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0)) nil)
        (jm_init_0 this)
        (jm_addListenerInterface_1 (DisplayChangeEventHandler.jm_getInstance_0) this)
        (setf l_size (length (JR.lexicalField this 'f_IMAGE)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_IMAGE) l_index) (NullImage.jstatic_NULL_IMAGE)))
                (setf l_index (JR.i32 (+ l_index 1))))))))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this AndroidBasicTitleProgressBar))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (/= (AndroidBasicTitleProgressBar.jstatic_background) 0)
                (progn
                (jm_addResource_2 (ResourceUtil.jm_getInstance_0) (AndroidBasicTitleProgressBar.jstatic_RESOURCE) (AndroidBasicTitleProgressBar.jstatic_background))
                (GameFeatureImageCacheFactory.jm_init_0)
                (setf (JR.lexicalField this 'f_image) (jm_getWithKey_1 (ImageCacheFactory.jm_getInstance_0) (AndroidBasicTitleProgressBar.jstatic_RESOURCE)))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_initActivity_1) (cl-defgeneric jm_initActivity_1 (this p1)))
(cl-defmethod jm_initActivity_1 ((this AndroidBasicTitleProgressBar) l_activity)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (not (eq (JR.lexicalField this 'f_midletActivity) l_activity))
                (progn
                (setf (JR.lexicalField this 'f_midletActivity) l_activity)
                (setf (JR.lexicalField this 'f_showTitleProgressBarRunnable) (ShowTitleProgressBarRunnable.jnew_2 (JR.lexicalField this 'f_midletActivity) this))
                (setf (JR.lexicalField this 'f_dismissTitleProgressBarRunnable) (DismissTitleProgressBarRunnable.jnew_2 (JR.lexicalField this 'f_midletActivity) this))
                (setf (JR.lexicalField this 'f_titleProgressDialogSetProgressRunnable) (TitleProgressBarSetProgressRunnable.jnew_2 (JR.lexicalField this 'f_midletActivity) this))
                (setf (JR.lexicalField this 'f_titleProgressDialogPortionSetProgressRunnable) (TitleProgressBarPortionSetProgressRunnable.jnew_2 (JR.lexicalField this 'f_midletActivity) this))
                (jm_loadProgressImages_0 this)))
            (jm_updateCurrent_0 this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_updateCurrent_0) (cl-defgeneric jm_updateCurrent_0 (this)))
(cl-defmethod jm_updateCurrent_0 ((this AndroidBasicTitleProgressBar))
  (let (l_displayInfo l_currentImage)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (not (jm_isBackground_0 this))
                (progn
                (setf (JR.lexicalField this 'f_animation) (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0)))
                (if (/= (AndroidBasicTitleProgressBar.jstatic_background) 0)
                (progn
                (setf l_displayInfo (DisplayInfoSingleton.jm_getInstance_0))
                (setf l_currentImage nil)
                (if (jm_isPortrait_0 l_displayInfo)
                    (progn
                    (setf l_currentImage (jm_getImage_1 this 0)))
                    (progn
                    (setf l_currentImage (jm_getImage_1 this 2))))
                (if (null l_currentImage)
                    (progn
                    (setf (JR.lexicalField this 'f_animation) (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0)))
                    (progn
                    (setf (JR.lexicalField this 'f_animation) (ImageAnimation.jnew_2 l_currentImage (AnimationBehavior.jm_getInstance_0))))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UPDATE) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this AndroidBasicTitleProgressBar) l_eventObject)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_onDisplayChangeEvent_1) (cl-defgeneric jm_onDisplayChangeEvent_1 (this p1)))
(cl-defmethod jm_onDisplayChangeEvent_1 ((this AndroidBasicTitleProgressBar) l_displayChangeEvent)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_loadProgressImages_0 this)
            (jm_updateCurrent_0 this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (jm_getStackTrace_1 (ExceptionUtil.jm_getInstance_0) l_e)) this (slot-value (JR.lexicalField this 'f_canvasStrings) 'f_ON_DISPLAY_CHANGE_EVENT))
            (setf (JR.lexicalField this 'f_animation) (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_loadProgressImages_0) (cl-defgeneric jm_loadProgressImages_0 (this)))
(cl-defmethod jm_loadProgressImages_0 ((this AndroidBasicTitleProgressBar))
  (let (l_displayInfo l_lastWidth l_lastHeight)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_displayInfo (DisplayInfoSingleton.jm_getInstance_0))
            (setf l_lastWidth (jm_getLastWidth_0 l_displayInfo))
            (setf l_lastHeight (jm_getLastHeight_0 l_displayInfo))
            (if (jm_isPortraitWH_2 l_displayInfo l_lastWidth l_lastHeight)
                (progn
                (jm_setImages_3 this 0 l_lastWidth l_lastHeight))
                (progn
                (jm_setImages_3 this 2 l_lastWidth l_lastHeight)))) (error (cond
 ((JR.catchMatches jcaught (quote (IllegalArgumentException ))) (let ((l_e (JR.caught jcaught)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "IllegalArgumentException " (jm_getStackTrace_1 (ExceptionUtil.jm_getInstance_0) l_e)) this "loadProgressImages")
            (setf (JR.lexicalField this 'f_animation) (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0))))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (jm_getStackTrace_1 (ExceptionUtil.jm_getInstance_0) l_e)) this "loadProgressImages")
            (setf (JR.lexicalField this 'f_animation) (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_isInitialized_0) (cl-defgeneric jm_isInitialized_0 (this)))
(cl-defmethod jm_isInitialized_0 ((this AndroidBasicTitleProgressBar))
  (let ()
    (cl-block jreturn
        (if (not (eq (JR.lexicalField this 'f_midletActivity) (AndroidUtil.jstatic_NULL_ACTIVITY)))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_start_0) (cl-defgeneric jm_start_0 (this)))
(cl-defmethod jm_start_0 ((this AndroidBasicTitleProgressBar))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START_METHOD_NAME))
            (JR.superCall (quote ProgressCanvas) (function jm_start_0) this)
            (jm_runOnUiThread_1 (JR.lexicalField this 'f_midletActivity) (JR.lexicalField this 'f_showTitleProgressBarRunnable))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START_METHOD_NAME) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_end_0) (cl-defgeneric jm_end_0 (this)))
(cl-defmethod jm_end_0 ((this AndroidBasicTitleProgressBar))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END_METHOD_NAME))
            (jm_runOnUiThread_1 (JR.lexicalField this 'f_midletActivity) (JR.lexicalField this 'f_dismissTitleProgressBarRunnable))
            (JR.superCall (quote ProgressCanvas) (function jm_end_0) this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END_METHOD_NAME) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_addEarlyPortion_3) (cl-defgeneric jm_addEarlyPortion_3 (this p1 p2 p3)))
(cl-defmethod jm_addEarlyPortion_3 ((this AndroidBasicTitleProgressBar) l_value l_text l_index)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf (JR.lexicalField this 'f_portion) l_value)
            (JR.superCall (quote ProgressCanvas) (function jm_addEarlyPortion_3) this l_value l_text l_index)
            (if (not (eq (JR.lexicalField this 'f_midletActivity) (AndroidUtil.jstatic_NULL_ACTIVITY)))
                (progn
                (jm_runOnUiThread_1 (JR.lexicalField this 'f_midletActivity) (JR.lexicalField this 'f_titleProgressDialogPortionSetProgressRunnable))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (JR.lexicalField this 'f_ADD_PORTION) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_addPortion_3) (cl-defgeneric jm_addPortion_3 (this p1 p2 p3)))
(cl-defmethod jm_addPortion_3 ((this AndroidBasicTitleProgressBar) l_value l_text l_index)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf (JR.lexicalField this 'f_portion) l_value)
            (JR.superCall (quote ProgressCanvas) (function jm_addPortion_3) this l_value l_text l_index)
            (jm_runOnUiThread_1 (JR.lexicalField this 'f_midletActivity) (JR.lexicalField this 'f_titleProgressDialogPortionSetProgressRunnable))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (JR.lexicalField this 'f_ADD_PORTION) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_addNormalPortion_2) (cl-defgeneric jm_addNormalPortion_2 (this p1 p2)))
(cl-defmethod jm_addNormalPortion_2 ((this AndroidBasicTitleProgressBar) l_value l_text)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf (JR.lexicalField this 'f_portion) l_value)
            (JR.superCall (quote ProgressCanvas) (function jm_addNormalPortion_2) this l_value l_text)
            (jm_runOnUiThread_1 (JR.lexicalField this 'f_midletActivity) (JR.lexicalField this 'f_titleProgressDialogPortionSetProgressRunnable))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (JR.lexicalField this 'f_ADD_PORTION) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_setValue_1) (cl-defgeneric jm_setValue_1 (this p1)))
(cl-defmethod jm_setValue_1 ((this AndroidBasicTitleProgressBar) l_value)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (JR.superCall (quote ProgressCanvas) (function jm_setValue_1) this l_value)
            (jm_runOnUiThread_1 (JR.lexicalField this 'f_midletActivity) (JR.lexicalField this 'f_titleProgressDialogSetProgressRunnable))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "setValue" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_waitUntilDisplayed_0) (cl-defgeneric jm_waitUntilDisplayed_0 (this)))
(cl-defmethod jm_waitUntilDisplayed_0 ((this AndroidBasicTitleProgressBar))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setImages_3) (cl-defgeneric jm_setImages_3 (this p1 p2 p3)))
(cl-defmethod jm_setImages_3 ((this AndroidBasicTitleProgressBar) l_index l_lastWidth l_lastHeight)
  (let (l_image l_nextIndex)
    (cl-block jreturn
        (setf l_image (JR.lexicalField this 'f_image))
        (if (not (eq l_image (NullImage.jstatic_NULL_IMAGE)))
            (progn
            (if (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (MainFeatureFactory.jm_getInstance_0) 'f_FULL_SCREEN))
                (progn
                (if (eq (aref (JR.lexicalField this 'f_IMAGE) l_index) (NullImage.jstatic_NULL_IMAGE))
                    (progn
                    (setf (aref (JR.lexicalField this 'f_IMAGE) l_index) (jm_createImage2_7 (ImageScaleUtil.jm_getInstance_0) (ImageCacheFactory.jm_getInstance_0) l_image (float l_lastWidth) (float (jm_getWidth_0 l_image)) (- (float l_lastHeight) 20.0) (float (jm_getHeight_0 l_image)) nil)))))
                (progn
                (setf l_nextIndex (JR.i32 (+ l_index 1)))
                (if (eq (aref (JR.lexicalField this 'f_IMAGE) l_nextIndex) (NullImage.jstatic_NULL_IMAGE))
                    (progn
                    (setf (aref (JR.lexicalField this 'f_IMAGE) l_nextIndex) (jm_createImage2_7 (ImageScaleUtil.jm_getInstance_0) (ImageCacheFactory.jm_getInstance_0) l_image (float l_lastWidth) (float (jm_getWidth_0 l_image)) (- (float l_lastHeight) 28.0) (float (jm_getHeight_0 l_image)) nil)))))))))))

    
(unless (fboundp 'jm_initOpenGL_1) (cl-defgeneric jm_initOpenGL_1 (this p1)))
(cl-defmethod jm_initOpenGL_1 ((this AndroidBasicTitleProgressBar) l_graphics)
  (let (l_preResourceImageUtil l_size l_index)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))
        (setf (JR.lexicalField this 'f_image) (jm_getWithKey_1 (GameFeatureImageCacheFactory.jm_getInstance_0) (AndroidBasicTitleProgressBar.jstatic_RESOURCE)))
        (setf l_preResourceImageUtil (PreResourceImageUtil.jm_getInstance_0))
        (setf l_size (length (JR.lexicalField this 'f_IMAGE)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (if (not (eq (aref (JR.lexicalField this 'f_IMAGE) l_index) (NullImage.jstatic_NULL_IMAGE)))
                (progn
                (setf (aref (JR.lexicalField this 'f_IMAGE) l_index) (jm_encapsulate_1 l_preResourceImageUtil (aref (JR.lexicalField this 'f_IMAGE) l_index))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_updateCurrent_0 this))))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this AndroidBasicTitleProgressBar) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_preResourceImageUtil l_size l_index)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UPDATE))
        (jm_initOpenGL_1 this l_graphics)
        (setf (JR.lexicalField this 'f_image) (jm_getWithKey_1 (GameFeatureImageCacheFactory.jm_getInstance_0) (AndroidBasicTitleProgressBar.jstatic_RESOURCE)))
        (setf l_preResourceImageUtil (PreResourceImageUtil.jm_getInstance_0))
        (setf l_size (length (JR.lexicalField this 'f_IMAGE)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (if (not (eq (aref (JR.lexicalField this 'f_IMAGE) l_index) (NullImage.jstatic_NULL_IMAGE)))
                (progn
                (jm_update_2 l_preResourceImageUtil l_graphics (aref (JR.lexicalField this 'f_IMAGE) l_index)))))
                (setf l_index (JR.i32 (+ l_index 1))))))))))

    
(unless (fboundp 'jm_getImage_1) (cl-defgeneric jm_getImage_1 (this p1)))
(cl-defmethod jm_getImage_1 ((this AndroidBasicTitleProgressBar) l_index)
  (let (l_image)
    (cl-block jreturn
        (setf l_image (NullImage.jstatic_NULL_IMAGE))
        (if (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (MainFeatureFactory.jm_getInstance_0) 'f_FULL_SCREEN))
            (progn
            (setf l_image (aref (JR.lexicalField this 'f_IMAGE) l_index)))
            (progn
            (setf l_image (aref (JR.lexicalField this 'f_IMAGE) (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_image))))

    
(unless (fboundp 'jm_paint2_1) (cl-defgeneric jm_paint2_1 (this p1)))
(cl-defmethod jm_paint2_1 ((this AndroidBasicTitleProgressBar) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_paintXY_3 (JR.lexicalField this 'f_animation) l_graphics 0 20)
            (JR.superCall (quote ProgressCanvas) (function jm_paint2_1) this l_graphics)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_canvasStrings) 'f_PAINT) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))))

    
(defun AndroidBasicTitleProgressBar.jm_setBackgroundResource_1 (l_background)
  (let ()
    (cl-block jreturn
        (setf (AndroidBasicTitleProgressBar.jstatic_background) l_background))))

    
(unless (fboundp 'jm_setBackground_1) (cl-defgeneric jm_setBackground_1 (this p1)))
(cl-defmethod jm_setBackground_1 ((this AndroidBasicTitleProgressBar) l_background)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote ProgressCanvas) (function jm_setBackground_1) this l_background)
        (jm_updateCurrent_0 this))))

    
(unless (fboundp 'jm_setPortion_1) (cl-defgeneric jm_setPortion_1 (this p1)))
(cl-defmethod jm_setPortion_1 ((this AndroidBasicTitleProgressBar) l_portion)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_portion) l_portion))))

    
(unless (fboundp 'jm_getPortion_0) (cl-defgeneric jm_getPortion_0 (this)))
(cl-defmethod jm_getPortion_0 ((this AndroidBasicTitleProgressBar))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_portion)))))
(JR.inheritStatics "AndroidBasicTitleProgressBar" "ProgressCanvas")
(JR.inheritStatics "AndroidBasicTitleProgressBar" "DisplayChangeEventListener")


(JR.classPackage "AndroidBasicTitleProgressBar" "org.allbinary.graphics.canvas.transition.progress")

