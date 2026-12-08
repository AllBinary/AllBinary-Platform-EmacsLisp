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
;;;; package org.allbinary.game.input

(defclass TestingInputSingleton (AllBinaryGameLayer)
  ((f_inputProcessorArray :initform nil)
   (f_testInputPaintable :initform nil)))

(JR.registerInterfaces (quote TestingInputSingleton) (quote (GameInputInterface )))

(defvar TestingInputSingleton.jcell_instance :jnone)
(defun TestingInputSingleton.jstatic_instance ()
  (when (eq TestingInputSingleton.jcell_instance :jnone) (setq TestingInputSingleton.jcell_instance nil) (setq TestingInputSingleton.jcell_instance (TestingInputSingleton.jnew_0)))
  TestingInputSingleton.jcell_instance)
(defun TestingInputSingleton.jset_instance (value) (setq TestingInputSingleton.jcell_instance value))
(gv-define-simple-setter TestingInputSingleton.jstatic_instance TestingInputSingleton.jset_instance)

    
(defun TestingInputSingleton.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TestingInputSingleton.jstatic_instance)))))

    
(defun TestingInputSingleton.jnew_0 ()
  (let ((this (make-instance 'TestingInputSingleton)))
    (TestingInputSingleton.jinit_0 this)
    this))

(defun TestingInputSingleton.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryGameLayer" 3 this (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (RectangleFactory.jstatic_SINGLETON) (ViewPosition.jm_getInstanceD_0))
    (setf (slot-value this 'f_inputProcessorArray) (JR.newArray nil (slot-value (InputFactory.jm_getInstance_0) 'f_MAX)))
    (setf (slot-value this 'f_testInputPaintable) (NullPaintable.jm_getInstance_0)) nil)
        (GameInputProcessorUtil.jm_init_1 (JR.lexicalField this 'f_inputProcessorArray))))
  this)

    
(unless (fboundp 'jm_initInputProcessors_0) (cl-defgeneric jm_initInputProcessors_0 (this)))
(cl-defmethod jm_initInputProcessors_0 ((this TestingInputSingleton))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_initInputProcessorsForTestInput_1) (cl-defgeneric jm_initInputProcessorsForTestInput_1 (this p1)))
(cl-defmethod jm_initInputProcessorsForTestInput_1 ((this TestingInputSingleton) l_aTestInputInterface)
  (let (l_testInputInterface)
    (cl-block jreturn
        (setf l_testInputInterface l_aTestInputInterface)
        (setf (JR.lexicalField this 'f_testInputPaintable) l_testInputInterface)
        (setf (aref (JR.lexicalField this 'f_inputProcessorArray) (Canvas.jstatic_UP)) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_input_TestingInputSingleton_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_allbinaryLayerManager l_gameKeyEvent) 
  (let ()
    (cl-block jreturn
                (jm_up_0 l_testInputInterface)))))) (JR.superInit "GameInputProcessor" 0 janon ) janon))
        (setf (aref (JR.lexicalField this 'f_inputProcessorArray) (Canvas.jstatic_DOWN)) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_input_TestingInputSingleton_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_allbinaryLayerManager l_gameKeyEvent) 
  (let ()
    (cl-block jreturn
                (jm_down_0 l_testInputInterface)))))) (JR.superInit "GameInputProcessor" 0 janon ) janon))
        (setf (aref (JR.lexicalField this 'f_inputProcessorArray) (Canvas.jstatic_LEFT)) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_input_TestingInputSingleton_3))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_allbinaryLayerManager l_gameKeyEvent) 
  (let ()
    (cl-block jreturn
                (jm_left_0 l_testInputInterface)))))) (JR.superInit "GameInputProcessor" 0 janon ) janon))
        (setf (aref (JR.lexicalField this 'f_inputProcessorArray) (Canvas.jstatic_RIGHT)) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_input_TestingInputSingleton_4))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_allbinaryLayerManager l_gameKeyEvent) 
  (let ()
    (cl-block jreturn
                (jm_right_0 l_testInputInterface)))))) (JR.superInit "GameInputProcessor" 0 janon ) janon))
        (setf (aref (JR.lexicalField this 'f_inputProcessorArray) (Canvas.jstatic_KEY_NUM7)) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_input_TestingInputSingleton_5))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_allbinaryLayerManager l_gameKeyEvent) 
  (let ()
    (cl-block jreturn
                (jm_strafeLeft_0 l_testInputInterface)))))) (JR.superInit "GameInputProcessor" 0 janon ) janon))
        (setf (aref (JR.lexicalField this 'f_inputProcessorArray) (Canvas.jstatic_KEY_NUM9)) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_input_TestingInputSingleton_6))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_allbinaryLayerManager l_gameKeyEvent) 
  (let ()
    (cl-block jreturn
                (jm_strafeRight_0 l_testInputInterface)))))) (JR.superInit "GameInputProcessor" 0 janon ) janon))
        (GameInputProcessorUtil.jm_init_1 (JR.lexicalField this 'f_inputProcessorArray)))))

    
(unless (fboundp 'jm_processInputList_2) (cl-defgeneric jm_processInputList_2 (this p1 p2)))
(cl-defmethod jm_processInputList_2 ((this TestingInputSingleton) l_allbinaryLayerManager l_list)
  (let (l_key l_gameKeyEvent l_size l_index)
    (cl-block jreturn
        (setf l_key 0)
        (setf l_gameKeyEvent nil)
        (setf l_size (jm_size_0 l_list))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_gameKeyEvent (aref (slot-value l_list 'f_objectArray) l_index))
            (setf l_key (jm_getKey_0 l_gameKeyEvent))
            (jm_processEvent_2 (aref (JR.lexicalField this 'f_inputProcessorArray) l_key) l_allbinaryLayerManager (GameKeyEvent.jstatic_NONE)))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_processInput_1) (cl-defgeneric jm_processInput_1 (this p1)))
(cl-defmethod jm_processInput_1 ((this TestingInputSingleton) l_allbinaryLayerManager)
  (if (or (and l_allbinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allbinaryLayerManager 'AllBinaryLayerManager)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_processInputList_2 this l_allbinaryLayerManager (jm_getGameKeyEventList_0 this))
        (jm_clear_0 (jm_getGameKeyEventList_0 this))))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this TestingInputSingleton) l_graphics)
  (let ()
    (cl-block jreturn
        (jm_paint_1 (JR.lexicalField this 'f_testInputPaintable) l_graphics))))

    
(unless (fboundp 'jm_implmentsGameInputInterface_0) (cl-defgeneric jm_implmentsGameInputInterface_0 (this)))
(cl-defmethod jm_implmentsGameInputInterface_0 ((this TestingInputSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))
(JR.inheritStatics "TestingInputSingleton" "AllBinaryGameLayer")
(JR.inheritStatics "TestingInputSingleton" "GameInputInterface")


(JR.classPackage "TestingInputSingleton" "org.allbinary.game.input")

(defclass JAnonymous_org_allbinary_game_input_TestingInputSingleton_1 (GameInputProcessor) ((jcallbacks :initform [])))
(JR.defmethod jm_processEvent_2 ((this JAnonymous_org_allbinary_game_input_TestingInputSingleton_1) l_allbinaryLayerManager l_gameKeyEvent) (funcall (aref (slot-value this 'jcallbacks) 0) this l_allbinaryLayerManager l_gameKeyEvent))

(defclass JAnonymous_org_allbinary_game_input_TestingInputSingleton_2 (GameInputProcessor) ((jcallbacks :initform [])))
(JR.defmethod jm_processEvent_2 ((this JAnonymous_org_allbinary_game_input_TestingInputSingleton_2) l_allbinaryLayerManager l_gameKeyEvent) (funcall (aref (slot-value this 'jcallbacks) 0) this l_allbinaryLayerManager l_gameKeyEvent))

(defclass JAnonymous_org_allbinary_game_input_TestingInputSingleton_3 (GameInputProcessor) ((jcallbacks :initform [])))
(JR.defmethod jm_processEvent_2 ((this JAnonymous_org_allbinary_game_input_TestingInputSingleton_3) l_allbinaryLayerManager l_gameKeyEvent) (funcall (aref (slot-value this 'jcallbacks) 0) this l_allbinaryLayerManager l_gameKeyEvent))

(defclass JAnonymous_org_allbinary_game_input_TestingInputSingleton_4 (GameInputProcessor) ((jcallbacks :initform [])))
(JR.defmethod jm_processEvent_2 ((this JAnonymous_org_allbinary_game_input_TestingInputSingleton_4) l_allbinaryLayerManager l_gameKeyEvent) (funcall (aref (slot-value this 'jcallbacks) 0) this l_allbinaryLayerManager l_gameKeyEvent))

(defclass JAnonymous_org_allbinary_game_input_TestingInputSingleton_5 (GameInputProcessor) ((jcallbacks :initform [])))
(JR.defmethod jm_processEvent_2 ((this JAnonymous_org_allbinary_game_input_TestingInputSingleton_5) l_allbinaryLayerManager l_gameKeyEvent) (funcall (aref (slot-value this 'jcallbacks) 0) this l_allbinaryLayerManager l_gameKeyEvent))

(defclass JAnonymous_org_allbinary_game_input_TestingInputSingleton_6 (GameInputProcessor) ((jcallbacks :initform [])))
(JR.defmethod jm_processEvent_2 ((this JAnonymous_org_allbinary_game_input_TestingInputSingleton_6) l_allbinaryLayerManager l_gameKeyEvent) (funcall (aref (slot-value this 'jcallbacks) 0) this l_allbinaryLayerManager l_gameKeyEvent))

