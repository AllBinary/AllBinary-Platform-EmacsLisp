;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.opengles

(defclass OpenGLUtil (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_renderStrings :initform nil)
   (f_canvasStrings :initform nil)
   (f_displayInfoSingleton :initform nil)
   (f_preResourceImageUtil :initform nil)
   (f_lockObject :initform nil)
   (f_anyType :initform nil)
   (f_list :initform nil)
   (f_runnableList :initform nil)
   (f_created :initform nil)
   (f_surfaceCreatedAndInitialized :initform nil)))

(defvar OpenGLUtil.jcell_instance :jnone)
(defun OpenGLUtil.jstatic_instance ()
  (when (eq OpenGLUtil.jcell_instance :jnone) (setq OpenGLUtil.jcell_instance nil) (setq OpenGLUtil.jcell_instance (OpenGLUtil.jnew_0)))
  OpenGLUtil.jcell_instance)
(defun OpenGLUtil.jset_instance (value) (setq OpenGLUtil.jcell_instance value))
(gv-define-simple-setter OpenGLUtil.jstatic_instance OpenGLUtil.jset_instance)

(defun OpenGLUtil.jnew_0 ()
  (let ((this (make-instance 'OpenGLUtil)))
    (OpenGLUtil.jinit_0 this)
    this))

(defun OpenGLUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_renderStrings) (RendererStrings.jm_getInstance_0))
    (setf (slot-value this 'f_canvasStrings) (CanvasStrings.jm_getInstance_0))
    (setf (slot-value this 'f_displayInfoSingleton) (DisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_preResourceImageUtil) (PreResourceImageUtil.jm_getInstance_0))
    (setf (slot-value this 'f_lockObject) (SynchObject.jnew_0))
    (setf (slot-value this 'f_anyType) (SynchObject.jnew_0))
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_runnableList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_created) nil)
    (setf (slot-value this 'f_surfaceCreatedAndInitialized) nil)
  this)

    
(defun OpenGLUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_onSurfaceCreated_1) (cl-defgeneric jm_onSurfaceCreated_1 (this p1)))
(cl-defmethod jm_onSurfaceCreated_1 ((this OpenGLUtil) l_gl)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (not (JR.lexicalField this 'f_created))
                (progn
                (setf (JR.lexicalField this 'f_created) t)
                (PreLogUtil.jm_put_3 (JR.concat (slot-value (CommonLabels.jm_getInstance_0) 'f_START_LABEL) (jm_toString_0 (OpenGLCapabilities.jm_getInstance_0))) this (slot-value (JR.lexicalField this 'f_renderStrings) 'f_ON_SURFACE_CREATED))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_renderStrings) 'f_ON_SURFACE_CREATED) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_onSurfaceCreated_2) (cl-defgeneric jm_onSurfaceCreated_2 (this p1 p2)))
(cl-defmethod jm_onSurfaceCreated_2 ((this OpenGLUtil) l_gl l_loadTextures)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_load_1 l_loadTextures l_gl)
            (jm_logError_1 (OpenGLLogUtil.jm_getInstance_0) l_gl)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_renderStrings) 'f_ON_SURFACE_CREATED) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_onSurfaceChanged_2) (cl-defgeneric jm_onSurfaceChanged_2 (this p1 p2)))
(cl-defmethod jm_onSurfaceChanged_2 ((this OpenGLUtil) l_gl l_graphics)
  (let (l_progressCanvas)
    (cl-block jreturn
        (if (not (JR.lexicalField this 'f_surfaceCreatedAndInitialized))
            (progn
            (jm_init_0 l_graphics)
            (setf (JR.lexicalField this 'f_surfaceCreatedAndInitialized) t)))
        (jm_update_0 l_graphics)
        (setf l_progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (jm_update_1 l_progressCanvas l_graphics)
        (jm_update_1 (OpenGLImageCacheFactory.jm_getInstance_0) l_gl)
        (jm_processRunnables_0 this)
        (jm_set_1 this l_gl))))

    
(unless (fboundp 'jm_addImage_1) (cl-defgeneric jm_addImage_1 (this p1)))
(cl-defmethod jm_addImage_1 ((this OpenGLUtil) l_image)
  (let (l_encapsulateImage)
    (cl-block jreturn
        (setf l_encapsulateImage (jm_encapsulate_1 (JR.lexicalField this 'f_preResourceImageUtil) l_image))
        (if (not (eq l_encapsulateImage l_image))
            (progn
            (JR.withMonitor ((JR.lexicalField this 'f_anyType))
                (jm_add_1 (JR.lexicalField this 'f_list) l_encapsulateImage))
            (cl-return-from jreturn l_encapsulateImage)))
        (cl-return-from jreturn l_image))))

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this OpenGLUtil))
  (let ()
    (cl-block jreturn
        (JR.withMonitor ((JR.lexicalField this 'f_anyType))
            (jm_clear_0 (JR.lexicalField this 'f_list))))))

    
(unless (fboundp 'jm_addRunnable_1) (cl-defgeneric jm_addRunnable_1 (this p1)))
(cl-defmethod jm_addRunnable_1 ((this OpenGLUtil) l_runnable)
  (let ()
    (cl-block jreturn
        (JR.withMonitor ((JR.lexicalField this 'f_lockObject))
            (if (not (jm_contains_1 (JR.lexicalField this 'f_runnableList) l_runnable))
                (progn
                (jm_add_1 (JR.lexicalField this 'f_runnableList) l_runnable)
                (jm_add_1 (JR.lexicalField this 'f_displayInfoSingleton) (slot-value (JR.lexicalField this 'f_canvasStrings) 'f_SCALED_IMAGES))))))))

    
(unless (fboundp 'jm_processRunnables_0) (cl-defgeneric jm_processRunnables_0 (this)))
(cl-defmethod jm_processRunnables_0 ((this OpenGLUtil))
  (let (l_runnable l_size l_index)
    (cl-block jreturn
        (JR.withMonitor ((JR.lexicalField this 'f_lockObject))
            (setf l_runnable nil)
            (setf l_size (jm_size_0 (JR.lexicalField this 'f_runnableList)))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_runnable (jm_get_1 (JR.lexicalField this 'f_runnableList) l_index))
                (jm_run_0 l_runnable))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (jm_clear_0 (JR.lexicalField this 'f_runnableList))))))

    
(unless (fboundp 'jm_set_1) (cl-defgeneric jm_set_1 (this p1)))
(cl-defmethod jm_set_1 ((this OpenGLUtil) l_gl)
  (let (l_size l_image l_index2)
    (cl-block jreturn
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_list)))
        (setf l_image nil)
        (progn
            (setf l_index2 0)
            (cl-block jbreak (while (< l_index2 l_size)
                (cl-block jcontinue
            (setf l_image (jm_get_1 (JR.lexicalField this 'f_list) l_index2))
            (jm_set_1 l_image l_gl))
                (setf l_index2 (JR.i32 (+ l_index2 1)))))))))


(JR.classPackage "OpenGLUtil" "org.allbinary.graphics.opengles")

