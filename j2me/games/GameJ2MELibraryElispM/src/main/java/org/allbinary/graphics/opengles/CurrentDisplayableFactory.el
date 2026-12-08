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
;;;; package org.allbinary.graphics.opengles

(defclass CurrentDisplayableFactory (JObject)
  ((f_commonStrings :initform nil)
   (f_canvasStrings :initform nil)
   (f_stringUtil :initform nil)
   (f_SET_DISPLAYABLE :initform nil)
   (f_SET_RUNNABLE :initform nil)
   (f_CLEAR_RUNNABLE :initform nil)
   (f_SET_USED_RUNNABLE :initform nil)
   (f_RUNNABLE :initform nil)
   (f_RUNNABLE_WAS_ALREADY_IN_USE :initform nil)
   (f_DEFAULT_CHILD_NAME_LIST :initform nil)
   (f_displayable :initform nil)
   (f_openGlReadydisplayable :initform nil)
   (f_runnable :initform nil)
   (f_usedRunnable :initform nil)))

(defvar CurrentDisplayableFactory.jcell_instance :jnone)
(defun CurrentDisplayableFactory.jstatic_instance ()
  (when (eq CurrentDisplayableFactory.jcell_instance :jnone) (setq CurrentDisplayableFactory.jcell_instance nil) (setq CurrentDisplayableFactory.jcell_instance (CurrentDisplayableFactory.jnew_0)))
  CurrentDisplayableFactory.jcell_instance)
(defun CurrentDisplayableFactory.jset_instance (value) (setq CurrentDisplayableFactory.jcell_instance value))
(gv-define-simple-setter CurrentDisplayableFactory.jstatic_instance CurrentDisplayableFactory.jset_instance)

    
(defun CurrentDisplayableFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CurrentDisplayableFactory.jstatic_instance)))))

    
(defun CurrentDisplayableFactory.jnew_0 ()
  (let ((this (make-instance 'CurrentDisplayableFactory)))
    (CurrentDisplayableFactory.jinit_0 this)
    this))

(defun CurrentDisplayableFactory.jinit_0 (this)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_canvasStrings) (CanvasStrings.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_SET_DISPLAYABLE) "setDisplayable")
    (setf (slot-value this 'f_SET_RUNNABLE) "setRunnable")
    (setf (slot-value this 'f_CLEAR_RUNNABLE) "clearRunnable")
    (setf (slot-value this 'f_SET_USED_RUNNABLE) "setUsedRunnable")
    (setf (slot-value this 'f_RUNNABLE) "Runnable: ")
    (setf (slot-value this 'f_RUNNABLE_WAS_ALREADY_IN_USE) "Runnable was already in use: ")
    (setf (slot-value this 'f_DEFAULT_CHILD_NAME_LIST) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_displayable) (NullDisplayable.jm_getInstance_0))
    (setf (slot-value this 'f_openGlReadydisplayable) (NullDisplayable.jm_getInstance_0))
    (setf (slot-value this 'f_runnable) (NullWaitGameRunnable.jm_getInstance_0))
    (setf (slot-value this 'f_usedRunnable) (NullWaitGameRunnable.jm_getInstance_0))
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_DEFAULT_CHILD_NAME_LIST) (slot-value (JR.lexicalField this 'f_canvasStrings) 'f_ABOUT))
        (jm_add_1 (JR.lexicalField this 'f_DEFAULT_CHILD_NAME_LIST) (slot-value (JR.lexicalField this 'f_canvasStrings) 'f_OPTIONS))
        (jm_add_1 (JR.lexicalField this 'f_DEFAULT_CHILD_NAME_LIST) (GameInputMappingCanvas.jstatic_NAME))
        (jm_add_1 (JR.lexicalField this 'f_DEFAULT_CHILD_NAME_LIST) (GameInputMappingInstructionsCanvas.jstatic_NAME))
        (jm_add_1 (JR.lexicalField this 'f_DEFAULT_CHILD_NAME_LIST) (HighScoresCanvas.jstatic_NAME))))
  this)

    
(unless (fboundp 'jm_setMyCanvas_1) (cl-defgeneric jm_setMyCanvas_1 (this p1)))
(cl-defmethod jm_setMyCanvas_1 ((this CurrentDisplayableFactory) l_displayable)
  (let ()
    (cl-block jreturn
        (if (JR.instanceOf (JR.lexicalField this 'f_displayable) 'MyCanvas)
            (progn
            (if (jm_hasChild_1 l_displayable (JR.lexicalField this 'f_displayable))
                (progn
                (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Child Displayable is already set for: ") (jm_toString_1 (JR.lexicalField this 'f_stringUtil) l_displayable))) this (JR.lexicalField this 'f_SET_DISPLAYABLE))
                (cl-return-from jreturn)))))
        (jm_setDisplayable_1 this l_displayable))))

    
(unless (fboundp 'jm_setDisplayable_1) (cl-defgeneric jm_setDisplayable_1 (this p1)))
(cl-defmethod jm_setDisplayable_1 ((this CurrentDisplayableFactory) l_displayable)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_displayable) l_displayable)
        (jm_setOpenGlReadydisplayable_1 this l_displayable))))

    
(unless (fboundp 'jm_setOpenGlReadydisplayable_1) (cl-defgeneric jm_setOpenGlReadydisplayable_1 (this p1)))
(cl-defmethod jm_setOpenGlReadydisplayable_1 ((this CurrentDisplayableFactory) l_openGlReadydisplayable)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_openGlReadydisplayable) l_openGlReadydisplayable)
        (jm_update_0 this))))

    
(unless (fboundp 'jm_getOpenGlReadydisplayable_0) (cl-defgeneric jm_getOpenGlReadydisplayable_0 (this)))
(cl-defmethod jm_getOpenGlReadydisplayable_0 ((this CurrentDisplayableFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_openGlReadydisplayable)))))

    
(unless (fboundp 'jm_setRunnable_1) (cl-defgeneric jm_setRunnable_1 (this p1)))
(cl-defmethod jm_setRunnable_1 ((this CurrentDisplayableFactory) l_runnable)
  (let ()
    (cl-block jreturn
        (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_RUNNABLE)) (jm_toString_1 (JR.lexicalField this 'f_stringUtil) l_runnable))) this (JR.lexicalField this 'f_SET_RUNNABLE))
        (setf (JR.lexicalField this 'f_runnable) l_runnable)
        (if (not (eq (JR.lexicalField this 'f_usedRunnable) (JR.lexicalField this 'f_runnable)))
            (progn
            (jm_update_0 this))
            (progn
            (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_RUNNABLE_WAS_ALREADY_IN_USE)) (jm_toString_1 (JR.lexicalField this 'f_stringUtil) l_runnable))) this (JR.lexicalField this 'f_SET_RUNNABLE)))))))

    
(unless (fboundp 'jm_clearRunnable_0) (cl-defgeneric jm_clearRunnable_0 (this)))
(cl-defmethod jm_clearRunnable_0 ((this CurrentDisplayableFactory))
  (let ()
    (cl-block jreturn
        (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_RUNNABLE)) (jm_toString_1 (JR.lexicalField this 'f_stringUtil) (NullRunnable.jm_getInstance_0)))) this (JR.lexicalField this 'f_CLEAR_RUNNABLE))
        (jm_setUsedRunnable_1 this (NullWaitGameRunnable.jm_getInstance_0)))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this CurrentDisplayableFactory))
  (let (l_commonSeps l_features l_stringMaker)
    (cl-block jreturn
        (JR.withMonitor (this)
            (setf l_commonSeps (CommonSeps.jm_getInstance_0))
            (setf l_features (Features.jm_getInstance_0))
            (setf l_stringMaker (StringMaker.jnew_0))
            (jm_append_1 l_stringMaker (jm_toString_1 (JR.lexicalField this 'f_stringUtil) (JR.lexicalField this 'f_openGlReadydisplayable)))
            (if (and (SWTUtil.jstatic_isSWT) (not (jm_isDefault_1 l_features (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL))))
                (progn
                (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 l_stringMaker (slot-value l_commonSeps 'f_SPACE)) (SWTUtil.jstatic_SWT)) (slot-value l_commonSeps 'f_SPACE)) (JR.lexicalField this 'f_RUNNABLE)) (jm_toString_1 (JR.lexicalField this 'f_stringUtil) (NullRunnable.jm_getInstance_0)))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UPDATE))
                (jm_setUsedRunnable_1 this (NullWaitGameRunnable.jm_getInstance_0)))
                (if (J2MEUtil.jm_isHTML_0)
                (progn
                (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 l_stringMaker (slot-value l_commonSeps 'f_SPACE)) (slot-value (GraphicsStrings.jm_getInstance_0) 'f_HTML)) (slot-value l_commonSeps 'f_SPACE)) (JR.lexicalField this 'f_RUNNABLE)) (jm_toString_1 (JR.lexicalField this 'f_stringUtil) (JR.lexicalField this 'f_runnable)))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UPDATE))
                (jm_setUsedRunnable_1 this (JR.lexicalField this 'f_runnable)))
                (if (or (or (JR.instanceOf (JR.lexicalField this 'f_openGlReadydisplayable) 'DemoCanvas) (JR.instanceOf (JR.lexicalField this 'f_openGlReadydisplayable) 'AllBinaryGameCanvas)) (jm_isDefault_1 l_features (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL)))
                (progn
                (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 l_stringMaker (slot-value l_commonSeps 'f_SPACE)) (JR.toString (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL))) (slot-value l_commonSeps 'f_SPACE)) (JR.lexicalField this 'f_RUNNABLE)) (jm_toString_1 (JR.lexicalField this 'f_stringUtil) (JR.lexicalField this 'f_runnable)))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UPDATE))
                (jm_setUsedRunnable_1 this (JR.lexicalField this 'f_runnable)))
                (progn
                (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 l_stringMaker (JR.lexicalField this 'f_RUNNABLE)) (jm_toString_1 (JR.lexicalField this 'f_stringUtil) (NullRunnable.jm_getInstance_0)))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UPDATE))
                (jm_setUsedRunnable_1 this (NullWaitGameRunnable.jm_getInstance_0))))))))))

    
(unless (fboundp 'jm_getDisplayable_0) (cl-defgeneric jm_getDisplayable_0 (this)))
(cl-defmethod jm_getDisplayable_0 ((this CurrentDisplayableFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_displayable)))))

    
(unless (fboundp 'jm_getUsedRunnable_0) (cl-defgeneric jm_getUsedRunnable_0 (this)))
(cl-defmethod jm_getUsedRunnable_0 ((this CurrentDisplayableFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_usedRunnable)))))

    
(unless (fboundp 'jm_setUsedRunnable_1) (cl-defgeneric jm_setUsedRunnable_1 (this p1)))
(cl-defmethod jm_setUsedRunnable_1 ((this CurrentDisplayableFactory) l_usedRunnable)
  (let ()
    (cl-block jreturn
        (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_RUNNABLE)) (jm_toString_1 (JR.lexicalField this 'f_stringUtil) (JR.lexicalField this 'f_runnable))) (slot-value (CommonSeps.jm_getInstance_0) 'f_COLON_SEP)) (jm_toString_1 (JR.lexicalField this 'f_stringUtil) l_usedRunnable))) this (JR.lexicalField this 'f_SET_USED_RUNNABLE))
        (setf (JR.lexicalField this 'f_usedRunnable) l_usedRunnable))))


(JR.classPackage "CurrentDisplayableFactory" "org.allbinary.graphics.opengles")

